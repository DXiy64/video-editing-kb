#requires -Version 5.1
<#
.SYNOPSIS
    零外部依赖重建个人视频剪辑总知识库 AI 索引：
    - 00-AI检索总索引.md（L1 轻路由索引，≤ 12 KB）
    - 04-AE特效案例库/_index.md（L2 案例库子索引，≤ 35 KB）
    - index.jsonl（全库紧凑单行 JSONL 元数据）
.USAGE
    powershell -ExecutionPolicy Bypass -File scripts/build_index.ps1
#>

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$RepoRoot = Split-Path -Parent $PSScriptRoot
$Utf8NoBom = New-Object System.Text.UTF8Encoding($false)

function Write-Utf8NoBomLf {
    param(
        [Parameter(Mandatory = $true)][string]$Path,
        [Parameter(Mandatory = $true)][string]$Content
    )
    $normalized = ($Content -replace "`r`n", "`n") -replace "`r", "`n"
    if (-not $normalized.EndsWith("`n")) {
        $normalized += "`n"
    }
    [System.IO.File]::WriteAllText($Path, $normalized, $Utf8NoBom)
}

function Clean-MdCell {
    param([string]$Text)
    if ([string]::IsNullOrWhiteSpace($Text)) { return '' }
    $s = $Text -replace '`', ''
    $s = $s -replace '\|', '/'
    $s = ($s -replace '\s+', ' ').Trim()
    return $s
}

function Escape-JsonString {
    param([string]$Value)
    if ($null -eq $Value) { return '""' }
    $sb = New-Object System.Text.StringBuilder
    [void]$sb.Append('"')
    foreach ($ch in $Value.ToCharArray()) {
        switch ([int]$ch) {
            34 { [void]$sb.Append('\"') }   # "
            92 { [void]$sb.Append('\\') }   # \
            8  { [void]$sb.Append('\b') }
            12 { [void]$sb.Append('\f') }
            10 { [void]$sb.Append('\n') }
            13 { [void]$sb.Append('\r') }
            9  { [void]$sb.Append('\t') }
            default {
                if ([int]$ch -lt 32) {
                    [void]$sb.Append(('\u{0:x4}' -f [int]$ch))
                } else {
                    [void]$sb.Append($ch)
                }
            }
        }
    }
    [void]$sb.Append('"')
    return $sb.ToString()
}

function ConvertTo-CompactJsonLine {
    param([System.Collections.Specialized.OrderedDictionary]$Map)
    $parts = New-Object System.Collections.Generic.List[string]
    foreach ($k in $Map.Keys) {
        $v = $Map[$k]
        $keyJson = Escape-JsonString ([string]$k)
        if ($null -eq $v) {
            $valJson = 'null'
        } elseif ($v -is [bool]) {
            $valJson = if ($v) { 'true' } else { 'false' }
        } elseif ($v -is [int] -or $v -is [long] -or $v -is [double]) {
            $valJson = [string]$v
        } elseif ($v -is [System.Collections.IEnumerable] -and -not ($v -is [string])) {
            $items = New-Object System.Collections.Generic.List[string]
            foreach ($item in $v) {
                $items.Add((Escape-JsonString ([string]$item)))
            }
            $valJson = '[' + ($items -join ',') + ']'
        } else {
            $valJson = Escape-JsonString ([string]$v)
        }
        $parts.Add("${keyJson}:${valJson}")
    }
    return '{' + ($parts -join ',') + '}'
}

function Unquote-Yaml {
    param([string]$Val)
    if ($null -eq $Val) { return '' }
    $t = $Val.Trim()
    if (($t.StartsWith('"') -and $t.EndsWith('"')) -or ($t.StartsWith("'") -and $t.EndsWith("'"))) {
        if ($t.Length -ge 2) {
            $t = $t.Substring(1, $t.Length - 2)
        }
    }
    return $t.Trim()
}

function Parse-MarkdownDoc {
    param([System.IO.FileInfo]$File)

    $relPath = $File.FullName.Substring($RepoRoot.Length + 1) -replace '\\', '/'
    $raw = [System.IO.File]::ReadAllText($File.FullName, [System.Text.Encoding]::UTF8)
    $lines = ($raw -replace "`r`n", "`n") -split "`n"

    $fm = @{}
    $bodyStart = 0

    if ($lines.Count -ge 3 -and $lines[0].Trim() -eq '---') {
        $endIdx = -1
        for ($i = 1; $i -lt $lines.Count; $i++) {
            if ($lines[$i].Trim() -eq '---') {
                $endIdx = $i
                break
            }
        }
        if ($endIdx -gt 0) {
            $bodyStart = $endIdx + 1
            $currentListKey = $null
            for ($i = 1; $i -lt $endIdx; $i++) {
                $line = $lines[$i]
                if ([string]::IsNullOrWhiteSpace($line) -or $line.Trim().StartsWith('#')) {
                    continue
                }
                if ($line -match '^\s*-\s+(.*)$' -and $null -ne $currentListKey) {
                    $item = Unquote-Yaml $Matches[1]
                    if (-not [string]::IsNullOrWhiteSpace($item)) {
                        $fm[$currentListKey].Add($item)
                    }
                    continue
                }
                if ($line -match '^([A-Za-z0-9_\-]+)\s*:\s*(.*)$') {
                    $k = $Matches[1].Trim()
                    $rest = $Matches[2].Trim()
                    if ([string]::IsNullOrEmpty($rest)) {
                        $fm[$k] = New-Object System.Collections.Generic.List[string]
                        $currentListKey = $k
                    } elseif ($rest.StartsWith('[') -and $rest.EndsWith(']')) {
                        $inner = $rest.Substring(1, $rest.Length - 2).Trim()
                        $list = New-Object System.Collections.Generic.List[string]
                        if (-not [string]::IsNullOrEmpty($inner)) {
                            foreach ($seg in ($inner -split ',')) {
                                $u = Unquote-Yaml $seg
                                if (-not [string]::IsNullOrWhiteSpace($u)) { $list.Add($u) }
                            }
                        }
                        $fm[$k] = $list
                        $currentListKey = $null
                    } else {
                        $fm[$k] = Unquote-Yaml $rest
                        $currentListKey = $null
                    }
                }
            }
        }
    }

    # Extract H1 title and fallback summary from body
    $h1 = ''
    $fallbackSummary = ''
    $inCode = $false
    for ($i = $bodyStart; $i -lt $lines.Count; $i++) {
        $ln = $lines[$i].Trim()
        if ($ln.StartsWith('```')) {
            $inCode = -not $inCode
            continue
        }
        if ($inCode -or [string]::IsNullOrWhiteSpace($ln)) { continue }
        if ([string]::IsNullOrEmpty($h1) -and $ln -match '^#\s+(.+)$') {
            $h1 = ($Matches[1].Trim() -replace '^[\p{Cs}\p{So}\u2600-\u27BF\uFE0F\s]+', '').Trim()
            continue
        }
        if ([string]::IsNullOrEmpty($fallbackSummary)) {
            if ($ln -match '^(#|---|> \[!|> 🏠|\||!\[|<)') { continue }
            $cleanLine = $ln -replace '^>\s*', ''
            $cleanLine = $cleanLine -replace '\[\[([^\]|]+)\|([^\]]+)\]\]', '$2'
            $cleanLine = $cleanLine -replace '\[\[([^\]]+)\]\]', '$1'
            $cleanLine = $cleanLine -replace '\[([^\]]+)\]\([^\)]+\)', '$1'
            $cleanLine = $cleanLine -replace '[*_`]', ''
            $cleanLine = ($cleanLine -replace '\s+', ' ').Trim()
            if ($cleanLine.Length -ge 8) {
                if ($cleanLine.Length -gt 70) {
                    $cleanLine = $cleanLine.Substring(0, 68) + '…'
                }
                $fallbackSummary = $cleanLine
            }
        }
        if (-not [string]::IsNullOrEmpty($h1) -and -not [string]::IsNullOrEmpty($fallbackSummary)) {
            break
        }
    }

    $baseName = [System.IO.Path]::GetFileNameWithoutExtension($File.Name)
    $title = if ($fm.ContainsKey('title') -and -not [string]::IsNullOrWhiteSpace([string]$fm['title'])) {
        Clean-MdCell ([string]$fm['title'])
    } elseif (-not [string]::IsNullOrWhiteSpace($h1)) {
        Clean-MdCell $h1
    } else {
        Clean-MdCell $baseName
    }

    $segs = $relPath -split '/'
    $topDir = $segs[0]

    # Classify doc_type & pipeline
    $docType = 'note'
    $pipeline = $topDir
    switch ($topDir) {
        '01-通用剪辑底座与急救' { $docType = 'base' }
        '02-AE表达式与脚本库'   { $docType = 'expression' }
        '03-AE专项工作流' {
            $docType = 'methodology'
            if ($segs.Count -ge 3) {
                $pipeline = "$($segs[1])/$($segs[2])"
            } elseif ($segs.Count -ge 2) {
                $pipeline = $segs[1]
            }
        }
        '04-AE特效案例库' {
            if ($File.Name -eq 'parameter-sheet.md') {
                $docType = 'reference'
            } else {
                $docType = 'case'
            }
            if ($segs.Count -ge 2) {
                $pipeline = $segs[1]
            }
        }
        '05-PR剪辑实战库' { $docType = 'methodology' }
        '06-剪映实战库'   { $docType = 'methodology' }
        '07-个人实战随手记' { $docType = 'note' }
        default { $docType = 'note' }
    }

    if ($fm.ContainsKey('pipeline') -and -not [string]::IsNullOrWhiteSpace([string]$fm['pipeline'])) {
        $pipeline = [string]$fm['pipeline']
    }

    $software = if ($fm.ContainsKey('software') -and -not [string]::IsNullOrWhiteSpace([string]$fm['software'])) {
        [string]$fm['software']
    } else {
        switch ($topDir) {
            '05-PR剪辑实战库' { 'Premiere Pro' }
            '06-剪映实战库'   { '剪映' }
            '07-个人实战随手记' { '通用' }
            default { 'After Effects' }
        }
    }

    $plugins = New-Object System.Collections.Generic.List[string]
    if ($fm.ContainsKey('plugins')) {
        if ($fm['plugins'] -is [System.Collections.IEnumerable] -and -not ($fm['plugins'] -is [string])) {
            foreach ($p in $fm['plugins']) { if (-not [string]::IsNullOrWhiteSpace($p)) { $plugins.Add([string]$p) } }
        } elseif (-not [string]::IsNullOrWhiteSpace([string]$fm['plugins'])) {
            $plugins.Add([string]$fm['plugins'])
        }
    }

    $tags = New-Object System.Collections.Generic.List[string]
    if ($fm.ContainsKey('tags')) {
        if ($fm['tags'] -is [System.Collections.IEnumerable] -and -not ($fm['tags'] -is [string])) {
            foreach ($t in $fm['tags']) { if (-not [string]::IsNullOrWhiteSpace($t)) { $tags.Add([string]$t) } }
        } elseif (-not [string]::IsNullOrWhiteSpace([string]$fm['tags'])) {
            $tags.Add([string]$fm['tags'])
        }
    }

    $pluginRequired = $false
    if ($fm.ContainsKey('plugin_required')) {
        $pluginRequired = ([string]$fm['plugin_required']).ToLower() -eq 'true'
    } else {
        $nonNative = @($plugins | Where-Object { $_ -notmatch '^(AE原生|AE自带|原生|无|None)$' })
        $pluginRequired = $nonNative.Count -gt 0
    }

    $summary = if ($fm.ContainsKey('summary') -and -not [string]::IsNullOrWhiteSpace([string]$fm['summary'])) {
        Clean-MdCell ([string]$fm['summary'])
    } else {
        Clean-MdCell $fallbackSummary
    }

    $hasParamSheet = $false
    $paramSheetPath = ''
    if ($docType -eq 'case') {
        $candidate = Join-Path $File.DirectoryName 'references\parameter-sheet.md'
        if (Test-Path -LiteralPath $candidate) {
            $hasParamSheet = $true
            $paramSheetPath = $candidate.Substring($RepoRoot.Length + 1) -replace '\\', '/'
        }
    }

    return [PSCustomObject]@{
        Path            = $relPath
        BaseName        = $baseName
        TopDir          = $topDir
        Title           = $title
        DocType         = $docType
        Software        = $software
        Pipeline        = $pipeline
        PluginRequired  = $pluginRequired
        Plugins         = @($plugins)
        Tags            = @($tags)
        Summary         = $summary
        HasParamSheet   = $hasParamSheet
        ParamSheetPath  = $paramSheetPath
        Category        = if ($fm.ContainsKey('category')) { [string]$fm['category'] } else { '' }
    }
}

# 1. Scan all content .md files
$skipDirs = @('.git', '.obsidian', '90-模板', '99-附件与离线版', 'scripts')
$skipRootFiles = @(
    'README.md',
    'AGENTS.md',
    '00-AI检索总索引.md',
    '00-首页（MOC总览）.md',
    '00-Obsidian新手3分钟上手指南.md'
)

$allMdFiles = Get-ChildItem -Path $RepoRoot -Recurse -File -Filter '*.md' | Where-Object {
    $rel = $_.FullName.Substring($RepoRoot.Length + 1) -replace '\\', '/'
    $parts = $rel -split '/'
    if ($skipDirs -contains $parts[0]) { return $false }
    if ($parts.Count -eq 1 -and ($skipRootFiles -contains $parts[0])) { return $false }
    if ($rel -eq '04-AE特效案例库/_index.md') { return $false }
    return $true
} | Sort-Object { $_.FullName }

$docs = New-Object System.Collections.Generic.List[object]
foreach ($f in $allMdFiles) {
    $docs.Add((Parse-MarkdownDoc -File $f))
}

# 2. Write index.jsonl
$jsonlLines = New-Object System.Collections.Generic.List[string]
foreach ($d in $docs) {
    $map = [ordered]@{
        path            = $d.Path
        title           = $d.Title
        doc_type        = $d.DocType
        software        = $d.Software
        pipeline        = $d.Pipeline
        plugin_required = [bool]$d.PluginRequired
        plugins         = @($d.Plugins)
        tags            = @($d.Tags)
        summary         = $d.Summary
    }
    $jsonlLines.Add((ConvertTo-CompactJsonLine -Map $map))
}
$jsonlPath = Join-Path $RepoRoot 'index.jsonl'
Write-Utf8NoBomLf -Path $jsonlPath -Content ($jsonlLines -join "`n")

# 3. Build L2 index: 04-AE特效案例库/_index.md (<= 35 KB)
$cases = @($docs | Where-Object { $_.DocType -eq 'case' } | Sort-Object Pipeline, BaseName)
$paramRefs = @($docs | Where-Object { $_.DocType -eq 'reference' } | Sort-Object Path)

$pipeLabels = [ordered]@{
    '01-纯AE原生'         = '01-原生'
    '02-Element3D与混合'  = '02-E3D'
    '03-Trapcode粒子与3D' = '03-Trapcode'
    '04-Stardust节点粒子' = '04-Stardust'
    '05-物理流体与专精扩展' = '05-物理扩展'
}

$pipeStats = New-Object System.Collections.Generic.List[string]
foreach ($pk in $pipeLabels.Keys) {
    $cnt = @($cases | Where-Object { $_.Pipeline -eq $pk }).Count
    $pipeStats.Add("$pk ($cnt)")
}

# Scene reverse-lookup classification (6 scenes)
$sceneRules = [ordered]@{
    '转场（Transition）'         = '转场|擦除|变脸|翻转切换|Wipe|Transition'
    '文字与排版动效'             = '文字|歌词|字母|字符|标题|翻牌|发牌|Text|Lyric'
    '冲击帧、残影与速度线'       = '冲击帧|黑白闪|残影|拖尾|速度线|白边抽帧|电波'
    '粒子、光效与氛围背景'       = '粒子|烟花|飘带|花瓣|花海|火焰|瀑布|圣诞树|星光|丝光|水彩|网格背景|频谱|光晕|流光|气泡|光线|能量|剑流'
    '3D空间、模型与生长阵列'     = '3D|立体|胶卷|空间|隧道|魔方|阶梯|生长|铠甲|城市|教室|地图|礼盒|图书|卡牌|镜中|雨伞|翻书|钟摆|风车|方块|杯子|心脏|苹果|宝石|幻术|透视|剑阵|模型|概念线条|场景'
    '破碎、物理掉落与流体'       = '破碎|玻璃|碰撞|刚体|掉落|绳索|液体|倒酒|洒水|水流|眼泪|流体|RealFlow|Physic|Newton|Shatter'
}

$l2 = New-Object System.Collections.Generic.List[string]
$l2.Add('---')
$l2.Add('title: "AE 特效案例库 L2 索引（111 篇 · 按管线与画面场景反查）"')
$l2.Add('software: "After Effects"')
$l2.Add('category: "AI索引"')
$l2.Add('tags:')
$l2.Add('  - AE')
$l2.Add('  - AI索引')
$l2.Add('  - AE特效案例')
$l2.Add('---')
$l2.Add('')
$l2.Add('# 🔥 04 · AE 特效案例库 L2 索引（' + $cases.Count + ' 篇）')
$l2.Add('')
$l2.Add('> 🏠 返回：[[00-首页（MOC总览）]] ｜ [[00-AI检索总索引|L1 总路由索引]]')
$l2.Add('> 管线分布：' + ($pipeStats -join ' · ') + ' ｜ 全量参数表：' + $paramRefs.Count + ' 份')
$l2.Add('> 由 `scripts/build_index.ps1` 自动生成；AI 检索请先看场景反查表或下表，定位 1~3 篇后按路径读取正文。')
$l2.Add('')
$l2.Add('## 一、全量参数核查表直达（' + $paramRefs.Count + ' 份）')
$l2.Add('')
$l2.Add('| 所属案例 | 参数表精确路径 |')
$l2.Add('| :--- | :--- |')
foreach ($c in ($cases | Where-Object { $_.HasParamSheet })) {
    $l2.Add('| [[' + $c.BaseName + ']] | `' + $c.ParamSheetPath + '` |')
}
$l2.Add('')
$l2.Add('## 二、按画面场景反查速览表')
$l2.Add('')
$l2.Add('| 画面场景 | 匹配案例（Obsidian 可直接点击） |')
$l2.Add('| :--- | :--- |')
foreach ($scene in $sceneRules.Keys) {
    $rx = $sceneRules[$scene]
    $matched = @($cases | Where-Object {
        ($_.BaseName + ' ' + $_.Summary + ' ' + $_.Category) -match $rx
    })
    $links = @($matched | ForEach-Object { '[[' + $_.BaseName + ']]' })
    $l2.Add('| **' + $scene + '** (' + $matched.Count + ') | ' + ($links -join '、') + ' |')
}
$l2.Add('')
$l2.Add('## 三、' + $cases.Count + ' 篇案例全量检索表')
$l2.Add('')
$l2.Add('> 下表「路径」均为相对于 `04-AE特效案例库/` 的路径（读取时拼接前缀 `04-AE特效案例库/` 即可）。')
$l2.Add('')
$l2.Add('| # | 管线 | 案例名称 | 纯原生 | 核心插件 | 简介 | 相对路径（`04-AE特效案例库/` 下） |')
$l2.Add('| :-: | :--- | :--- | :-: | :--- | :--- | :--- |')

$idx = 0
foreach ($c in $cases) {
    $idx++
    $pShort = if ($pipeLabels.Contains($c.Pipeline)) { $pipeLabels[$c.Pipeline] } else { $c.Pipeline }
    $nativeFlag = if ($c.PluginRequired) { '否' } else { '是' }
    $plugStr = Clean-MdCell ($c.Plugins -join ', ')
    $sumStr = Clean-MdCell $c.Summary
    if ($c.HasParamSheet -and $sumStr -notmatch '参数表') {
        $sumStr += '（附参数表）'
    }
    $subPath = $c.Path -replace '^04-AE特效案例库/', ''
    $l2.Add("| $idx | $pShort | $(Clean-MdCell $c.BaseName) | $nativeFlag | $plugStr | $sumStr | ``$subPath`` |")
}

$l2Path = Join-Path $RepoRoot '04-AE特效案例库\_index.md'
Write-Utf8NoBomLf -Path $l2Path -Content ($l2 -join "`n")

# 4. Build L1 light router index: 00-AI检索总索引.md (<= 12 KB)
$baseDocs = @($docs | Where-Object { $_.TopDir -eq '01-通用剪辑底座与急救' } | Sort-Object Path)
$exprDocs = @($docs | Where-Object { $_.TopDir -eq '02-AE表达式与脚本库' } | Sort-Object Path)
$gmvDocs  = @($docs | Where-Object { $_.Path -like '03-AE专项工作流/01-GMV高燃卡点全流程/*' })
$mgpvDocs = @($docs | Where-Object { $_.Path -like '03-AE专项工作流/02-MG与PV动效全流程/*' })
$prDocs   = @($docs | Where-Object { $_.TopDir -eq '05-PR剪辑实战库' } | Sort-Object Path)
$jyDocs   = @($docs | Where-Object { $_.TopDir -eq '06-剪映实战库' } | Sort-Object Path)
$noteDocs = @($docs | Where-Object { $_.TopDir -eq '07-个人实战随手记' } | Sort-Object Path)

function Get-ChapterSummaryLines {
    param([array]$TrackDocs, [string]$TrackPrefix)
    $chapters = $TrackDocs | Where-Object { $_.Path -ne "$TrackPrefix/00-AE_GMV全流程总览.md" -and $_.Path -ne "$TrackPrefix/00-AE_MG与PV全流程总览.md" } | Group-Object {
        $rest = $_.Path.Substring($TrackPrefix.Length + 1)
        ($rest -split '/')[0]
    } | Sort-Object Name
    $out = New-Object System.Collections.Generic.List[string]
    foreach ($ch in $chapters) {
        $names = @($ch.Group | Sort-Object BaseName | ForEach-Object { $_.BaseName })
        $out.Add("- **$($ch.Name)**（$($ch.Count)篇）：" + ($names -join '、'))
    }
    return $out
}

$gmvChapters  = Get-ChapterSummaryLines -TrackDocs $gmvDocs  -TrackPrefix '03-AE专项工作流/01-GMV高燃卡点全流程'
$mgpvChapters = Get-ChapterSummaryLines -TrackDocs $mgpvDocs -TrackPrefix '03-AE专项工作流/02-MG与PV动效全流程'

$l1 = New-Object System.Collections.Generic.List[string]
$l1.Add('---')
$l1.Add('title: "全库 AI 检索总索引（L1 轻路由）"')
$l1.Add('tags:')
$l1.Add('  - AI索引')
$l1.Add('  - 检索入口')
$l1.Add('---')
$l1.Add('')
$l1.Add('# 🤖 全库 AI 检索总索引（L1 轻路由）')
$l1.Add('')
$l1.Add('> **给 AI 助手的硬指令**（详见根目录 `AGENTS.md`）：全库共索引 **' + $docs.Count + ' 篇**文档。')
$l1.Add('> 1. 先按下方「意图路由表」锁定模块；查 111 篇特效案例请读 L2 `04-AE特效案例库/_index.md`；跨库关键词/标签秒查请直接 `grep index.jsonl`。')
$l1.Add('> 2. 定位 1~3 篇后按相对路径精准 `read_file`，严禁扫描 `images/`、`99-附件与离线版/`、`.obsidian/` 与 `.git/`。')
$l1.Add('')
$l1.Add('## 一、提问意图 → 模块路由表')
$l1.Add('')
$l1.Add('| 用户提问意图 / 痛点 | 优先直达路径（唯一真相源优先） |')
$l1.Add('| :--- | :--- |')
$l1.Add('| 报错、黑屏、卡顿、色带、黑边、预乘、Twixtor丢帧、3D穿模 | `01-通用剪辑底座与急救/01-AE翻车急救总手册.md` |')
$l1.Add('| 预览提速、16bpc防糊、B站4K/抖音防二压、透明通道交付PR/剪映 | `01-通用剪辑底座与急救/02-画质优化与跨软件交付.md` |')
$l1.Add('| 装什么插件/脚本、安装路径避坑、收费插件免费AE原生平替 | `01-通用剪辑底座与急救/03-插件脚本总账与原生平替.md` |')
$l1.Add('| 速度/值图表曲线、24/30/60fps与BPM换算、快捷键、音效混音 | `01-通用剪辑底座与急救/04-曲线帧率快捷键与音效底座.md` |')
$l1.Add('| 过冲/弹跳/抖动/循环/延迟/防除零等宽描边/自适应底框表达式 | `02-AE表达式与脚本库/00-AE表达式与脚本总览.md` |')
$l1.Add('| FPS/游戏集锦 GMV、Flow & Velocity 卡点、打击感、OBS录屏 | `03-AE专项工作流/01-GMV高燃卡点全流程/00-AE_GMV全流程总览.md` |')
$l1.Add('| MG 矢量动效、歌词/曲绘 PV、PS 立绘 2.5D、3D 运镜、多 Cut 分镜 | `03-AE专项工作流/02-MG与PV动效全流程/00-AE_MG与PV全流程总览.md` |')
$l1.Add('| 找具体 AE 特效做法（火焰/破碎/流体/E3D/Particular/Stardust/纯原生） | L2 `04-AE特效案例库/_index.md` 或 `grep index.jsonl` |')
$l1.Add('| Premiere Pro / 剪映技巧 / 个人实战复盘随手记 | 见下方 `05`/`06`/`07` 目录表或 `grep index.jsonl` |')
$l1.Add('')
$l1.Add('## 二、唯一真相源底座（`01` & `02`）')
$l1.Add('')
$l1.Add('| 模块 | 文档标题 | 精确路径 |')
$l1.Add('| :--- | :--- | :--- |')
foreach ($d in $baseDocs) {
    $l1.Add('| 01-通用底座 | ' + $d.Title + ' | `' + $d.Path + '` |')
}
foreach ($d in $exprDocs) {
    $l1.Add('| 02-表达式库 | ' + $d.Title + ' | `' + $d.Path + '` |')
}
$l1.Add('')
$l1.Add('## 三、AE 专项全流程工作流（`03-AE专项工作流/`）')
$l1.Add('')
$l1.Add('### 1. GMV 高燃卡点全流程（' + $gmvDocs.Count + ' 篇）')
$l1.Add('- 总览入口：`03-AE专项工作流/01-GMV高燃卡点全流程/00-AE_GMV全流程总览.md`')
foreach ($line in $gmvChapters) { $l1.Add($line) }
$l1.Add('')
$l1.Add('### 2. MG 与 PV 动效全流程（' + $mgpvDocs.Count + ' 篇）')
$l1.Add('- 总览入口：`03-AE专项工作流/02-MG与PV动效全流程/00-AE_MG与PV全流程总览.md`')
foreach ($line in $mgpvChapters) { $l1.Add($line) }
$l1.Add('')
$l1.Add('## 四、AE 特效案例库 L2 与机器检索入口')
$l1.Add('')
$l1.Add('- **L2 案例库子索引**（' + $cases.Count + ' 篇案例 + ' + $paramRefs.Count + ' 份参数表 + 6 大场景反查）：`04-AE特效案例库/_index.md`')
$l1.Add('- **全库紧凑 JSONL**（' + $docs.Count + ' 行，含 `path/title/doc_type/software/pipeline/plugin_required/plugins/tags/summary`）：`index.jsonl`')
$l1.Add('')
$l1.Add('## 五、PR / 剪映 / 个人实战随手记（`05` ~ `07`）')
$l1.Add('')
$l1.Add('| 模块 | 文档标题 | 精确路径 |')
$l1.Add('| :--- | :--- | :--- |')
foreach ($d in @($prDocs + $jyDocs + $noteDocs)) {
    $l1.Add('| ' + $d.TopDir + ' | ' + $d.Title + ' | `' + $d.Path + '` |')
}

$l1Path = Join-Path $RepoRoot '00-AI检索总索引.md'
Write-Utf8NoBomLf -Path $l1Path -Content ($l1 -join "`n")

# Summary output
$l1Size = [math]::Round((Get-Item $l1Path).Length / 1KB, 2)
$l2Size = [math]::Round((Get-Item $l2Path).Length / 1KB, 2)
$jlSize = [math]::Round((Get-Item $jsonlPath).Length / 1KB, 2)
Write-Host "Build completed successfully:"
Write-Host ("  - 00-AI检索总索引.md       : {0} KB (limit <= 12 KB)" -f $l1Size)
Write-Host ("  - 04-AE特效案例库/_index.md: {0} KB (limit <= 35 KB)" -f $l2Size)
Write-Host ("  - index.jsonl              : {0} KB ({1} docs)" -f $jlSize, $docs.Count)
