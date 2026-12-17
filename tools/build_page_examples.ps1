<#
.SYNOPSIS
    Compiles every PLC project under PageExamples and collects the compiler's messages.

.DESCRIPTION
    For each .plcproj under PageExamples, this script:
      1. creates a new, empty TwinCAT solution in a scratch folder,
      2. adds a COPY of the PLC project to it (the repository is not changed),
      3. runs "Check all objects", which compiles every object, including
         function blocks nothing references (a plain Build skips those),
      4. reads the Error List and writes it to a results file.

    Results:
      <OutDir>\results.csv     one line per message: project, level, file, line, text
      <OutDir>\summary.txt     errors and warnings per project

    Run from the repository root, with TwinCAT XAE closed:

        powershell -ExecutionPolicy Bypass -File tools\build_page_examples.ps1
        powershell -ExecutionPolicy Bypass -File tools\build_page_examples.ps1 -Only Command,State

    The script first checks a copy of one project with a deliberate error in it.
    If that error isn't reported, it stops: a clean result would mean nothing.

.PARAMETER OutDir
    Scratch folder for the solutions and the results. Deleted and re-created on each run.

.PARAMETER Only
    Project names to build. Default: all.

.PARAMETER Template
    Path of "TwinCAT Project.tsproj". Found automatically when left empty.

.PARAMETER ProgId
    COM ProgID of the shell to drive. Found automatically when left empty.
#>
param(
    [string]   $OutDir   = (Join-Path $env:TEMP 'PageExamplesBuild'),
    [string[]] $Only     = @(),
    [string]   $Template = '',
    [string]   $ProgId   = ''
)

$ErrorActionPreference = 'Stop'
$repoRoot = Split-Path -Parent $PSScriptRoot
$pagesDir = Join-Path $repoRoot 'PageExamples'

# ---------------------------------------------------------------- helpers

# COM calls into the shell are refused while it is busy. Try again for a while.
# IMPORTANT: TwinCAT tree items and the Error List are collections. PowerShell
# unrolls a collection that a script block or function returns, so a tree item
# with no children comes back as nothing. The script blocks below therefore
# never return an object: they assign it to a $script: variable instead.
function Invoke-WithRetry([scriptblock] $__action, [int] $__tries = 60) {
    # The names start with __ so they can't hide a variable the script block uses.
    for ($__n = 0; $__n -lt $__tries; $__n++) {
        try { & $__action | Out-Null; return }
        catch {
            if ($_.Exception.Message -notmatch 'RPC_E_CALL_REJECTED|RPC_E_SERVERCALL_RETRYLATER|0x80010001|0x8001010A') { throw }
            Start-Sleep -Milliseconds 500
        }
    }
    throw "The shell stayed busy after $__tries tries."
}

# Reads a property or calls a method on a COM object by name, at run time.
# PowerShell's own COM support only knows the members of the interface the
# object reports first, and silently gives $null for the rest (for example
# DTE.ToolWindows, which belongs to DTE2). This asks the object directly.
# The result goes to $script:com, not to the return value (see above).
function Get-Com([object] $__obj, [string] $__member, [object[]] $__args = $null) {
    if ($null -eq $__obj) { throw "Get-Com: no object to read '$__member' from." }
    # PowerShell may wrap a value in a PSObject, which COM can't convert. Unwrap each argument.
    $__plain = $null
    if ($null -ne $__args) {
        $__plain = New-Object 'object[]' $__args.Length
        for ($__k = 0; $__k -lt $__args.Length; $__k++) {
            $__a = $__args[$__k]
            if ($__a -is [System.Management.Automation.PSObject]) { $__a = $__a.PSObject.BaseObject }
            $__plain[$__k] = $__a
        }
    }
    $__flags = [System.Reflection.BindingFlags]::GetProperty -bor [System.Reflection.BindingFlags]::InvokeMethod
    for ($__n = 0; $__n -lt 60; $__n++) {
        try {
            $script:com = [System.__ComObject].InvokeMember($__member, $__flags, $null, $__obj, $__plain)
            return
        }
        catch {
            $__text = $_.Exception.ToString()
            if ($__text -notmatch 'RPC_E_CALL_REJECTED|RPC_E_SERVERCALL_RETRYLATER|0x80010001|0x8001010A') {
                $__inner = $_.Exception; while ($null -ne $__inner.InnerException) { $__inner = $__inner.InnerException }
                Add-Diag "FAILED  $__member : $($__inner.GetType().Name): $($__inner.Message)"
                throw "reading '$__member': $($__inner.Message)"
            }
            Start-Sleep -Milliseconds 500
        }
    }
    throw "The shell stayed busy while reading '$__member'."
}

# Notes for diagnostics.txt: what each step of reading the results returned.
$script:diag = @()
function Add-Diag([string] $__line) { $script:diag += $__line }

# Counts compiler messages in the Output window's text. Used when the Error
# List can't be read. Returns nothing; adds to $script:errors, :warnings, :rows.
function Read-OutputText([string] $name, [string] $text) {
    foreach ($line in ($text -split "`r?`n")) {
        $level = $null
        if     ($line -match '(?i)\berror\b\s*:?\s*C\d{4}|(?i):\s*error\b|^\s*ERROR\b') { $level = 'Error' }
        elseif ($line -match '(?i)\bwarning\b\s*:?\s*C\d{4}|(?i):\s*warning\b|^\s*WARNING\b') { $level = 'Warning' }
        if ($null -eq $level) { continue }
        if ($line -match '(?i)\b\d+\s+(error|warning)s?\b|=====') { continue }      # summary lines
        if ($level -eq 'Error') { $script:errors++ } else { $script:warnings++ }
        $script:rows += [pscustomobject]@{ Project = $name; Level = $level; File = ''; Line = 0; Message = $line.Trim() }
    }
}

# ---------------------------------------------------------------- typed Error List reader
# The Error List can't be read through PowerShell's late-bound COM calls: the
# shell's first interface has no ToolWindows member, and the Error List object
# doesn't answer calls by name. So a few lines of C# read it through the typed
# interfaces in EnvDTE80.dll, the same way a C# Automation Interface program does.

function Find-Interop([string] $__name) {
    $__found = [System.Reflection.Assembly]::LoadWithPartialName($__name)
    if ($null -ne $__found) { return $__found.Location }
    $__roots = @(
        (Join-Path $env:ProgramFiles 'Beckhoff\TcXaeShell'),
        (Join-Path ${env:ProgramFiles(x86)} 'Beckhoff\TcXaeShell'),
        (Join-Path $env:ProgramFiles 'Microsoft Visual Studio'),
        (Join-Path ${env:ProgramFiles(x86)} 'Microsoft Visual Studio')
    )
    foreach ($__root in $__roots) {
        if (-not (Test-Path $__root)) { continue }
        $__direct = Join-Path $__root "Common7\IDE\PublicAssemblies\$__name.dll"
        if (Test-Path $__direct) { return $__direct }
        $__hit = Get-ChildItem -Path $__root -Recurse -Filter "$__name.dll" -ErrorAction SilentlyContinue |
                 Sort-Object { $_.FullName -notmatch 'PublicAssemblies' } | Select-Object -First 1
        if ($null -ne $__hit) { return $__hit.FullName }
    }
    throw "$__name.dll not found. It comes with TcXaeShell and Visual Studio."
}

function Add-ErrorListReader {
    $envdte   = Find-Interop 'EnvDTE'
    $envdte80 = Find-Interop 'EnvDTE80'
    Add-Diag "EnvDTE:   $envdte"
    Add-Diag "EnvDTE80: $envdte80"
    $references = @($envdte, $envdte80)
    # In the 2022 shell, EnvDTE80.dll only forwards its types to
    # Microsoft.VisualStudio.Interop.dll, which sits in the same folder.
    $interop = Join-Path (Split-Path -Parent $envdte80) 'Microsoft.VisualStudio.Interop.dll'
    if (Test-Path $interop) { $references += $interop; Add-Diag "Interop:  $interop" }
    # That assembly may be built against .NET Standard: reference the facade when there is one.
    $runtimeDir = [System.Runtime.InteropServices.RuntimeEnvironment]::GetRuntimeDirectory()
    foreach ($facade in @((Join-Path $runtimeDir 'netstandard.dll'), (Join-Path $runtimeDir 'Facades\netstandard.dll'))) {
        if (Test-Path $facade) { $references += $facade; Add-Diag "Facade:   $facade"; break }
    }
    foreach ($reference in $references) {
        if ($reference -notmatch 'netstandard\.dll$') { [System.Reflection.Assembly]::LoadFrom($reference) | Out-Null }
    }
    $code = @'
using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;

public static class TcErrorList
{
    private static T Retry<T>(Func<T> call)
    {
        for (int i = 0; ; i++)
        {
            try { return call(); }
            catch (COMException e)
            {
                // RPC_E_CALL_REJECTED, RPC_E_SERVERCALL_RETRYLATER: the shell is busy
                bool busy = e.ErrorCode == unchecked((int)0x80010001) || e.ErrorCode == unchecked((int)0x8001010A);
                if (!busy || i >= 120) throw;
                Thread.Sleep(500);
            }
        }
    }

    // One string per Error List item: level, file, line and text, separated by tabs.
    public static string[] Read(object dteObject)
    {
        EnvDTE80.DTE2 dte = (EnvDTE80.DTE2)dteObject;
        EnvDTE80.ErrorList list = Retry(() => dte.ToolWindows.ErrorList);
        Retry(() => { list.ShowErrors = true; list.ShowWarnings = true; list.ShowMessages = true; return 0; });

        // Wait until the list stops growing.
        int count = 0, last = -1, same = 0;
        for (int wait = 0; wait < 120 && same < 4; wait++)
        {
            Thread.Sleep(1000);
            count = Retry(() => list.ErrorItems.Count);
            if (count == last) same++; else { same = 0; last = count; }
        }

        EnvDTE80.ErrorItems items = Retry(() => list.ErrorItems);
        List<string> lines = new List<string>();
        for (int i = 1; i <= count; i++)
        {
            int index = i;
            EnvDTE80.ErrorItem item = Retry(() => items.Item(index));
            string level = "Message";
            EnvDTE80.vsBuildErrorLevel itemLevel = Retry(() => item.ErrorLevel);
            if (itemLevel == EnvDTE80.vsBuildErrorLevel.vsBuildErrorLevelHigh) level = "Error";
            else if (itemLevel == EnvDTE80.vsBuildErrorLevel.vsBuildErrorLevelMedium) level = "Warning";
            string file = ""; int line = 0; string text = "";
            try { file = Retry(() => item.FileName) ?? ""; } catch (Exception) { }
            try { line = Retry(() => item.Line); } catch (Exception) { }
            try { text = Retry(() => item.Description) ?? ""; } catch (Exception) { }
            text = text.Replace("\t", " ").Replace("\r", " ").Replace("\n", " ");
            lines.Add(level + "\t" + file + "\t" + line + "\t" + text);
        }
        return lines.ToArray();
    }
}
'@
    Add-Type -TypeDefinition $code -ReferencedAssemblies $references
}

function Find-Template {
    $candidates = @(
        'C:\Program Files (x86)\Beckhoff\TwinCAT\3.1\Components\Base\PrjTemplate\TwinCAT Project.tsproj',
        'C:\TwinCAT\3.1\Components\Base\PrjTemplate\TwinCAT Project.tsproj'
    )
    foreach ($c in $candidates) { if (Test-Path $c) { return $c } }
    throw 'TwinCAT Project.tsproj not found. Pass its path with -Template.'
}

function New-Shell {
    $ids = if ($ProgId) { @($ProgId) } else { @('TcXaeShell.DTE.17.0', 'TcXaeShell.DTE.15.0', 'VisualStudio.DTE.17.0') }
    foreach ($id in $ids) {
        try {
            $dte = New-Object -ComObject $id
            Write-Host "Using $id"
            return $dte
        } catch { }
    }
    throw "None of these could be started: $($ids -join ', '). Pass one with -ProgId."
}

# ---------------------------------------------------------------- main

if (-not $Template) { $Template = Find-Template }

$projects = Get-ChildItem -Path $pagesDir -Recurse -Filter *.plcproj | Sort-Object FullName
if ($Only.Count -gt 0) { $projects = $projects | Where-Object { $Only -contains $_.BaseName } }
if (-not $projects) { throw 'No PLC projects found.' }

if (Test-Path $OutDir) { Remove-Item $OutDir -Recurse -Force }
New-Item -ItemType Directory -Path $OutDir | Out-Null
$resultsFile = Join-Path $OutDir 'results.csv'
$summaryFile = Join-Path $OutDir 'summary.txt'

try { Add-ErrorListReader }
catch {
    "SCRIPT FAILED while preparing the Error List reader: $($_.Exception.Message)" | Set-Content -Path $summaryFile -Encoding UTF8
    $script:diag | Set-Content -Path (Join-Path $OutDir 'diagnostics.txt') -Encoding UTF8
    throw
}

$dte = New-Shell
$dte.SuppressUI = $true
# The window stays visible: tool windows such as the Error List are not
# created while the main window is hidden.
$dte.MainWindow.Visible = $true

# Adds a copy of one PLC project to a new scratch solution, checks all objects
# and reads the Error List. Results go to $script:errors, $script:warnings,
# $script:note and $script:rows.
$script:settleMs = 3000        # how long to let the Error List fill; the self-test raises it if TwinCAT is slower
$script:firstSeenMs = -1

function Test-PlcProject([string] $name, [string] $plcprojPath, [string] $slnDir, [bool] $expectError = $false) {
    $script:errors = 0; $script:warnings = 0; $script:note = ''; $step = 'start'
    try {
        $step = 'create the solution'
        $script:sln = $dte.Solution
        Invoke-WithRetry { $script:sln.Create($slnDir, $name) }

        $step = 'add the TwinCAT project from the template'
        $script:tcProject = $null
        Invoke-WithRetry { $script:tcProject = $script:sln.AddFromTemplate($Template, $slnDir, $name) }
        if ($null -eq $script:tcProject) {
            # AddFromTemplate can return nothing even when it worked: take the project from the solution.
            Invoke-WithRetry { $script:tcProject = $dte.Solution.Projects.Item(1) }
        }
        if ($null -eq $script:tcProject) { throw 'No TwinCAT project in the solution.' }

        $step = 'get the system manager'
        $script:sysMan = $null
        for ($wait = 0; $wait -lt 120 -and $null -eq $script:sysMan; $wait++) {
            Invoke-WithRetry { $script:sysMan = $script:tcProject.Object }
            if ($null -eq $script:sysMan) { Start-Sleep -Milliseconds 500 }
        }
        if ($null -eq $script:sysMan) { throw 'The project gave no system manager object.' }

        $step = 'find the PLC node'
        $script:plcNode = $null
        Invoke-WithRetry { $script:plcNode = $script:sysMan.LookupTreeItem('TIPC') }
        if ($null -eq $script:plcNode) { throw 'LookupTreeItem("TIPC") returned nothing.' }

        $step = 'add the PLC project'
        # SubType 0: copy the PLC project into the scratch solution.
        Invoke-WithRetry { $script:newPlc = $script:plcNode.CreateChild($name, 0, '', $plcprojPath) }

        $step = 'find the nested PLC project'
        $script:iec = $null
        Invoke-WithRetry { $script:iec = $script:sysMan.LookupTreeItem("TIPC^$name^$name Project") }
        if ($null -eq $script:iec) { throw "LookupTreeItem(""TIPC^$name^$name Project"") returned nothing." }

        $step = 'check all objects'
        try {
            Invoke-WithRetry { $script:checked = $script:iec.CheckAllObjects() }
        }
        catch {
            # Fall back to a normal build. It skips blocks nothing references.
            $script:note = "CheckAllObjects failed ($($_.Exception.Message)); used Build instead, which skips unreferenced blocks. "
            $step = 'build the solution'
            Invoke-WithRetry { $dte.Solution.SolutionBuild.Build($true) }
        }
        $step = 'wait for the check to finish'
        # Wait while a build runs, then until the Error List stops growing.
        for ($wait = 0; $wait -lt 600; $wait++) {
            $script:state = 0
            Invoke-WithRetry { $script:state = $dte.Solution.SolutionBuild.BuildState }
            if ($script:state -ne 2) { break }      # 2 = vsBuildStateInProgress
            Start-Sleep -Milliseconds 500
        }
        $script:outText = ''
        Add-Diag "--- $name"
        $fromList = $false
        try {
            $step = 'read the Error List'
            # TwinCAT fills the Error List a moment after the check returns, so read it
            # until it stops changing. The self-test knows an error must come and waits
            # for it; how long that took sets the waiting time for the real projects.
            $started = Get-Date; $last = -1; $stable = 0; $firstSeen = -1
            $minWait = $(if ($expectError) { 0 } else { $script:settleMs })
            $maxWait = $(if ($expectError) { 90000 } else { $minWait + 30000 })
            while ($true) {
                $lines = [TcErrorList]::Read($dte)
                $elapsed = ((Get-Date) - $started).TotalMilliseconds
                if ($lines.Length -gt 0 -and $firstSeen -lt 0) { $firstSeen = $elapsed }
                if ($lines.Length -eq $last) { $stable++ } else { $stable = 0; $last = $lines.Length }
                $settled = ($stable -ge 3) -and ($elapsed -ge $minWait)
                if ($settled -and ((-not $expectError) -or $lines.Length -gt 0)) { break }
                if ($elapsed -ge $maxWait) { break }
                Start-Sleep -Milliseconds 500
            }
            $script:firstSeenMs = $firstSeen
            Add-Diag "Error List items: $($lines.Length) (waited $([int]$elapsed) ms; first item after $([int]$firstSeen) ms)"
            foreach ($entry in $lines) {
                $field = $entry.Split("`t", 4)
                if ($field[0] -eq 'Error')   { $script:errors++ }
                if ($field[0] -eq 'Warning') { $script:warnings++ }
                if ($field[0] -ne 'Message') {
                    $script:rows += [pscustomobject]@{
                        Project = $name
                        Level   = $field[0]
                        File    = [System.IO.Path]::GetFileName($field[1])
                        Line    = $field[2]
                        Message = $field[3]
                    }
                }
            }
            $fromList = $true
            Add-Diag "Read from the Error List: $($script:errors) errors, $($script:warnings) warnings"
        }
        catch {
            # The Error List failed: count the messages in the Output window's text instead.
            Add-Diag "Error List not usable at step '$step': $($_.Exception.Message)"
            $script:errors = 0; $script:warnings = 0
            $script:rows = @($script:rows | Where-Object { $_.Project -ne $name })
            Read-OutputText $name $script:outText
            Add-Diag "Read from the Output window: $($script:errors) errors, $($script:warnings) warnings"
            $script:note += "Messages read from the Output window, not the Error List ($($_.Exception.Message)). "
        }
    }
    catch {
        $script:note += "SCRIPT FAILED at step '$step': $($_.Exception.Message)"
        Write-Warning "$name : $($script:note)"
    }
    finally {
        try { Invoke-WithRetry { $dte.Solution.Close($false) } } catch { }
        $script:plcNode = $null; $script:iec = $null; $script:newPlc = $null; $script:items = $null
        $script:list = $null; $script:sysMan = $null; $script:tcProject = $null
    }
}

# Proves the script can see a compile error: checks a copy of one project with
# an undefined variable written into it. If that reports no error, a result of
# "0 errors" for the real projects would mean nothing.
function Test-Script([System.IO.FileInfo] $project) {
    $src = Join-Path $OutDir '_SelfTestSource'
    Copy-Item -Path $project.Directory.FullName -Destination $src -Recurse
    $pou = Get-ChildItem -Path $src -Recurse -Filter *.TcPOU | Where-Object { $_.FullName -notmatch 'Borrowed' } | Select-Object -First 1
    $text = [System.IO.File]::ReadAllText($pou.FullName)
    $marker = '<ST><![CDATA['
    $at = $text.IndexOf($marker)
    if ($at -lt 0) { throw "Self-test: no implementation found in $($pou.Name)." }
    $text = $text.Insert($at + $marker.Length, "SelfTestUndefinedVariable := 1;`r`n")
    [System.IO.File]::WriteAllText($pou.FullName, $text, (New-Object System.Text.UTF8Encoding($false)))

    $slnDir = Join-Path $OutDir '_SelfTest'
    New-Item -ItemType Directory -Path $slnDir | Out-Null
    $rowsBefore = $script:rows
    Test-PlcProject $project.BaseName (Join-Path $src $project.Name) $slnDir $true | Out-Null
    if ($script:firstSeenMs -gt 0) { $script:settleMs = [Math]::Max(3000, [int](3 * $script:firstSeenMs)) }
    Add-Diag "Waiting time for each project's Error List: $($script:settleMs) ms"
    $script:rows = $rowsBefore
    return [pscustomobject]@{ Errors = $script:errors; Note = $script:note; File = $pou.Name }
}

$script:rows = @()
$summary = @()
try {
    Write-Host 'Self-test: checking a copy of one project with a deliberate error ...'
    $self = Test-Script $projects[0]
    if ($self.Errors -lt 1) {
        $summary += "SELF-TEST FAILED: a deliberate error in $($self.File) was not reported. $($self.Note)"
        $summary += 'The script cannot see compile errors, so no projects were checked.'
        throw 'Self-test failed. See summary.txt.'
    }
    $summary += "Self-test passed: the deliberate error in $($self.File) was reported ($($self.Errors) error(s))."
    Write-Host $summary[0]

    foreach ($p in $projects) {
        $name   = $p.BaseName
        $slnDir = Join-Path $OutDir $name
        New-Item -ItemType Directory -Path $slnDir | Out-Null
        Write-Host "Checking $name ..."
        Test-PlcProject $name $p.FullName $slnDir | Out-Null
        $summary += ('{0,-30} errors {1,4}   warnings {2,4}   {3}' -f $name, $script:errors, $script:warnings, $script:note)
    }
}
finally {
    $summary | Set-Content -Path $summaryFile -Encoding UTF8
    $script:diag | Set-Content -Path (Join-Path $OutDir 'diagnostics.txt') -Encoding UTF8
    $script:rows | Export-Csv -Path $resultsFile -NoTypeInformation -Encoding UTF8
    try { $dte.Quit() } catch { }
}

Write-Host ''
$summary | ForEach-Object { Write-Host $_ }
Write-Host ''
Write-Host "Results: $resultsFile"
Write-Host "Summary: $summaryFile"
