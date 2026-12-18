<#
.SYNOPSIS
PowerShell runner for standalone skill repository pro-difficult-conversation-script.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/pro-difficult-conversation-script'
)

$ErrorActionPreference = 'Stop'
$SkillId = '499'
$SkillSlug = 'pro-difficult-conversation-script'
$RepoUrl = 'https://github.com/vbc-official/pro-difficult-conversation-script.git'

$RequiredInputs = @(
    @{ Field = 'Relationship & Context'; Detail = 'Who the conversation is with (manager, report, peer, client, partner) and power dynamic.' },
    @{ Field = 'Observable Facts'; Detail = '2-3 specific recent examples (dates, actions, words) without emotional labels.' },
    @{ Field = 'Impact & Desired Outcome'; Detail = 'How the behavior affects the team/project/relationship and what concrete change is needed.' },
    @{ Field = 'Anticipated Reactions'; Detail = 'Likely defensive responses (denial, blame-shifting, silence, tears) to prepare for.' }
)
$Checklist = @(
    'SBI Fact-vs-Story preparation worksheet.',
    'Word-for-word 30-second opening script and setting checklist.',
    'Defensive-reaction de-escalation cheat sheet.',
    'Post-conversation agreement recap template.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Preparing Calm, Constructive Scripts for Difficult Conversations'
            Category = 'Career, Productivity & Creator'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
