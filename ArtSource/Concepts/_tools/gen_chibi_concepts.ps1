# gen_chibi_concepts.ps1 — sinh 15 SVG concept CHIBI (5 tuong meo x 3 cap do) theo anh tham chieu.
# Chay: powershell -NoProfile -ExecutionPolicy Bypass -File gen_chibi_concepts.ps1
$ErrorActionPreference = 'Stop'
$outDir = Split-Path -Parent $PSScriptRoot

function Fill-Tokens {
    param([string]$Text, [hashtable]$Map)
    foreach ($k in $Map.Keys) { $Text = $Text.Replace('{' + $k + '}', [string]$Map[$k]) }
    return $Text
}

# ---------- khung SVG ----------
$SvgTpl = @'
<svg xmlns="http://www.w3.org/2000/svg" width="640" height="640" viewBox="0 0 320 320">
  <title>{TITLE}</title>
  <defs>
    <pattern id="hatch" width="6" height="6" patternUnits="userSpaceOnUse" patternTransform="rotate(45)">
      <line x1="0" y1="0" x2="0" y2="6" stroke="#2A211C" stroke-width="1" opacity="0.30"/>
    </pattern>
  </defs>

  <g id="back">
{BACKBACK}
{TAIL}
{BACKFRONT}
  </g>

  <g id="flat">
{LEGS}
{OUTFIT}
{ARMS}
{HEAD}
{WEAPON}
{EMBLEM}
{FX}
  </g>

  <g id="shade">
    <ellipse cx="156" cy="300" rx="66" ry="8" fill="#2A211C" opacity="0.16"/>
    <ellipse cx="156" cy="212" rx="42" ry="12" fill="#2A211C" opacity="0.10"/>
{SHADE}
  </g>

  <g id="ink">
    <path d="M 112,172 L 76,166"/>
    <path d="M 112,178 L 78,184"/>
    <path d="M 200,172 L 236,166"/>
    <path d="M 200,178 L 234,184"/>
{INK}
  </g>
</svg>
'@

# ---------- dau chibi dung chung (thay {EARS} {FLUFF} {MARK} theo tung tuong) ----------
$HeadTpl = @'
{EARS}
{FLUFF}
    <path d="M 155,72 C 196,72 218,98 218,138 C 218,178 196,204 155,204 C 114,204 92,178 92,138 C 92,98 114,72 155,72 Z" fill="{FUR}" stroke="#2A211C" stroke-width="3"/>
{MARK}
    <ellipse cx="156" cy="172" rx="27" ry="19" fill="{CREAM}"/>
    <ellipse cx="132" cy="148" rx="16" ry="19" fill="#FFFDF6" stroke="#2A211C" stroke-width="2.2"/>
    <circle cx="134" cy="150" r="13" fill="{IRIS}"/>
    <ellipse cx="136" cy="150" rx="5.6" ry="9" fill="#2A211C"/>
    <circle cx="127" cy="141" r="4.6" fill="#FFFFFF"/>
    <circle cx="141" cy="159" r="2.2" fill="#FFFFFF"/>
    <ellipse cx="180" cy="148" rx="16" ry="19" fill="#FFFDF6" stroke="#2A211C" stroke-width="2.2"/>
    <circle cx="182" cy="150" r="13" fill="{IRIS}"/>
    <ellipse cx="184" cy="150" rx="5.6" ry="9" fill="#2A211C"/>
    <circle cx="175" cy="141" r="4.6" fill="#FFFFFF"/>
    <circle cx="189" cy="159" r="2.2" fill="#FFFFFF"/>
    <ellipse cx="110" cy="180" rx="13" ry="7" fill="#F2A79A" opacity="0.5"/>
    <ellipse cx="202" cy="180" rx="13" ry="7" fill="#F2A79A" opacity="0.5"/>
    <path d="M 151,168 L 161,168 L 156,174 Z" fill="{NOSE}" stroke="#2A211C" stroke-width="1.6"/>
    <path d="M 156,174 C 154,180 148,181 145,178" fill="none" stroke="#2A211C" stroke-width="2"/>
    <path d="M 156,174 C 158,180 164,181 167,178" fill="none" stroke="#2A211C" stroke-width="2"/>
'@

# ---------- tai: nhon (meo ta / My long ngan / Munchkin) va tron nho (Anh long ngan / Ba Tu) ----------
$EarsPointy = @'
    <path d="M 100,98 C 92,64 110,44 132,54 C 142,60 148,78 150,96 Z" fill="{FUR}" stroke="#2A211C" stroke-width="3"/>
    <path d="M 110,90 C 106,70 116,58 129,64 C 135,68 139,80 141,92 Z" fill="{INNER}"/>
    <path d="M 162,96 C 164,78 170,60 180,54 C 202,44 220,64 212,98 Z" fill="{FUR}" stroke="#2A211C" stroke-width="3"/>
    <path d="M 171,92 C 173,80 177,68 183,64 C 196,58 206,70 202,90 Z" fill="{INNER}"/>
'@

$EarsRound = @'
    <path d="M 104,98 C 98,72 118,56 138,66 C 146,71 150,84 152,96 Z" fill="{FUR}" stroke="#2A211C" stroke-width="3"/>
    <path d="M 114,92 C 110,78 120,70 130,74 C 136,78 140,86 142,92 Z" fill="{INNER}"/>
    <path d="M 162,96 C 164,84 168,72 178,66 C 198,58 216,74 210,98 Z" fill="{FUR}" stroke="#2A211C" stroke-width="3"/>
    <path d="M 172,92 C 174,84 178,76 184,74 C 194,70 204,78 200,92 Z" fill="{INNER}"/>
'@

# ---------- chan (chuan / ngan cho Munchkin) ----------
$LegsDefault = @'
    <path d="M 138,256 L 136,286" fill="none" stroke="#2A211C" stroke-width="24" stroke-linecap="round"/>
    <path d="M 138,256 L 136,286" fill="none" stroke="{FUR}" stroke-width="17" stroke-linecap="round"/>
    <path d="M 172,256 L 174,286" fill="none" stroke="#2A211C" stroke-width="24" stroke-linecap="round"/>
    <path d="M 172,256 L 174,286" fill="none" stroke="{FUR}" stroke-width="17" stroke-linecap="round"/>
    <ellipse cx="132" cy="292" rx="18" ry="9" fill="{FUR}" stroke="#2A211C" stroke-width="3"/>
    <ellipse cx="176" cy="292" rx="18" ry="9" fill="{FUR}" stroke="#2A211C" stroke-width="3"/>
    <path d="M 124,296 L 122,299" stroke="#2A211C" stroke-width="1.6" stroke-linecap="round"/>
    <path d="M 132,297 L 132,300" stroke="#2A211C" stroke-width="1.6" stroke-linecap="round"/>
    <path d="M 168,296 L 167,299" stroke="#2A211C" stroke-width="1.6" stroke-linecap="round"/>
    <path d="M 176,297 L 176,300" stroke="#2A211C" stroke-width="1.6" stroke-linecap="round"/>
'@

$LegsShort = @'
    <path d="M 136,258 L 134,278" fill="none" stroke="#2A211C" stroke-width="28" stroke-linecap="round"/>
    <path d="M 136,258 L 134,278" fill="none" stroke="{FUR}" stroke-width="21" stroke-linecap="round"/>
    <path d="M 174,258 L 176,278" fill="none" stroke="#2A211C" stroke-width="28" stroke-linecap="round"/>
    <path d="M 174,258 L 176,278" fill="none" stroke="{FUR}" stroke-width="21" stroke-linecap="round"/>
    <ellipse cx="130" cy="286" rx="21" ry="11" fill="{FUR}" stroke="#2A211C" stroke-width="3"/>
    <ellipse cx="179" cy="286" rx="21" ry="11" fill="{FUR}" stroke="#2A211C" stroke-width="3"/>
    <path d="M 121,291 L 119,294" stroke="#2A211C" stroke-width="1.6" stroke-linecap="round"/>
    <path d="M 130,292 L 130,295" stroke="#2A211C" stroke-width="1.6" stroke-linecap="round"/>
    <path d="M 171,291 L 170,294" stroke="#2A211C" stroke-width="1.6" stroke-linecap="round"/>
    <path d="M 180,292 L 180,295" stroke="#2A211C" stroke-width="1.6" stroke-linecap="round"/>
'@

# ---------- tay mac dinh (khong cam vu khi) ----------
$ArmsDefault = @'
    <path d="M 126,214 C 114,228 106,238 102,246" fill="none" stroke="#2A211C" stroke-width="22" stroke-linecap="round"/>
    <path d="M 126,214 C 114,228 106,238 102,246" fill="none" stroke="{FUR}" stroke-width="15" stroke-linecap="round"/>
    <circle cx="100" cy="251" r="10" fill="{CREAM}" stroke="#2A211C" stroke-width="2.6"/>
    <path d="M 186,214 C 198,226 206,236 212,244" fill="none" stroke="#2A211C" stroke-width="22" stroke-linecap="round"/>
    <path d="M 186,214 C 198,226 206,236 212,244" fill="none" stroke="{FUR}" stroke-width="15" stroke-linecap="round"/>
    <circle cx="216" cy="249" r="10" fill="{CREAM}" stroke="#2A211C" stroke-width="2.6"/>
'@

# tay phai voi dai ra giu vu khi (ban tay o ~ (258,232))
$ArmsHold = @'
    <path d="M 126,214 C 114,228 106,238 102,246" fill="none" stroke="#2A211C" stroke-width="22" stroke-linecap="round"/>
    <path d="M 126,214 C 114,228 106,238 102,246" fill="none" stroke="{FUR}" stroke-width="15" stroke-linecap="round"/>
    <circle cx="100" cy="251" r="10" fill="{CREAM}" stroke="#2A211C" stroke-width="2.6"/>
    <path d="M 186,210 C 214,214 240,222 254,230" fill="none" stroke="#2A211C" stroke-width="22" stroke-linecap="round"/>
    <path d="M 186,210 C 214,214 240,222 254,230" fill="none" stroke="{FUR}" stroke-width="15" stroke-linecap="round"/>
    <circle cx="259" cy="232" r="10" fill="{CREAM}" stroke="#2A211C" stroke-width="2.6"/>
'@

function Build-Svg {
    param($Cat, $Tier)
    $head = $HeadTpl.Replace('{EARS}', $Cat.earsSvg).Replace('{FLUFF}', [string]$Cat.fluff).Replace('{MARK}', [string]$Cat.mark)
    $legs = if ($Cat.legsSvg) { $Cat.legsSvg } else { $LegsDefault }
    $arms = if ($Tier.arms) { $Tier.arms } else { $ArmsDefault }
    $svg = $SvgTpl
    $svg = $svg.Replace('{TITLE}', [string]$Tier.title)
    $svg = $svg.Replace('{BACKBACK}', [string]$Tier.backBack)
    $svg = $svg.Replace('{TAIL}', [string]$Cat.tailSvg)
    $svg = $svg.Replace('{BACKFRONT}', [string]$Tier.backFront)
    $svg = $svg.Replace('{LEGS}', [string]$legs)
    $svg = $svg.Replace('{OUTFIT}', [string]$Tier.outfit)
    $svg = $svg.Replace('{ARMS}', [string]$arms)
    $svg = $svg.Replace('{HEAD}', [string]$head)
    $svg = $svg.Replace('{WEAPON}', [string]$Tier.weapon)
    $svg = $svg.Replace('{EMBLEM}', [string]$Tier.emblem)
    $svg = $svg.Replace('{FX}', [string]$Tier.fx)
    $svg = $svg.Replace('{SHADE}', [string]$Tier.shade)
    $svg = $svg.Replace('{INK}', [string]$Tier.ink)
    $map = @{
        FUR = $Cat.fur; FURD = $Cat.furDark; CREAM = $Cat.cream
        IRIS = $Cat.iris; INNER = $Cat.innerEar; NOSE = $Cat.nose
    }
    if ($Tier.map) { foreach ($k in $Tier.map.Keys) { $map[$k] = $Tier.map[$k] } }
    return (Fill-Tokens $svg $map)
}

# ============================================================
# HOA MIEU (cat_fire) — cung thu, long cam, My long ngan, NAM
# ============================================================
$fireTail = @'
    <path d="M 124,254 C 100,282 64,274 54,244 C 48,224 58,206 74,202" fill="none" stroke="#2A211C" stroke-width="21" stroke-linecap="round"/>
    <path d="M 124,254 C 100,282 64,274 54,244 C 48,224 58,206 74,202" fill="none" stroke="{FUR}" stroke-width="14" stroke-linecap="round"/>
'@
$fireMark = @'
    <path d="M 141,78 L 139,98" fill="none" stroke="{FURD}" stroke-width="6" stroke-linecap="round"/>
    <path d="M 156,74 L 156,98" fill="none" stroke="{FURD}" stroke-width="6" stroke-linecap="round"/>
    <path d="M 171,78 L 173,98" fill="none" stroke="{FURD}" stroke-width="6" stroke-linecap="round"/>
    <path d="M 100,146 C 106,150 113,152 120,152" fill="none" stroke="{FURD}" stroke-width="5" stroke-linecap="round"/>
    <path d="M 212,146 C 206,150 199,152 192,152" fill="none" stroke="{FURD}" stroke-width="5" stroke-linecap="round"/>
'@

$fireT1 = @{
    title     = 'Hoa Mieu (cat_fire) — Cap 1 Tan thu (chibi): cung thu, cung go ngan'
    backBack  = ''
    backFront = @'
    <path d="M 66,196 L 88,190 L 94,238 L 72,244 Z" fill="#8A5A32" stroke="#2A211C" stroke-width="2.6"/>
    <path d="M 70,192 L 62,170" stroke="#2A211C" stroke-width="4.5" stroke-linecap="round"/>
    <path d="M 82,190 L 80,166" stroke="#2A211C" stroke-width="4.5" stroke-linecap="round"/>
    <path d="M 60,176 C 54,168 56,158 64,154 C 64,164 68,168 73,170 Z" fill="#E05A2B" stroke="#2A211C" stroke-width="1.8"/>
    <path d="M 78,172 C 74,162 78,154 86,152 C 84,162 86,166 90,170 Z" fill="#E05A2B" stroke="#2A211C" stroke-width="1.8"/>
    <path d="M 74,196 C 68,188 62,180 56,174 C 54,186 60,196 70,202 Z" fill="#FF8A2B" stroke="#2A211C" stroke-width="1.8"/>
'@
    outfit    = @'
    <path d="M 126,198 C 114,214 114,250 120,268 L 190,268 C 196,250 196,214 184,198 Z" fill="{E1}" stroke="#2A211C" stroke-width="3"/>
    <path d="M 130,204 C 142,214 170,214 182,204 C 178,222 144,222 130,204 Z" fill="{E2}"/>
    <rect x="116" y="244" width="78" height="12" rx="4" fill="{E3}" stroke="#2A211C" stroke-width="2.5"/>
    <rect x="148" y="242" width="14" height="16" rx="3" fill="{E4}" stroke="#2A211C" stroke-width="2"/>
'@
    arms      = $ArmsHold
    weapon    = @'
    <path d="M 240,176 C 274,200 274,264 240,288" fill="none" stroke="#2A211C" stroke-width="11" stroke-linecap="round"/>
    <path d="M 240,176 C 274,200 274,264 240,288" fill="none" stroke="{E5}" stroke-width="6" stroke-linecap="round"/>
    <path d="M 240,176 L 240,288" fill="none" stroke="#2A211C" stroke-width="1.6"/>
    <path d="M 250,232 L 292,226" stroke="#2A211C" stroke-width="5" stroke-linecap="round"/>
    <path d="M 250,232 L 292,226" stroke="#C9A227" stroke-width="2.6" stroke-linecap="round"/>
    <path d="M 294,214 L 310,226 L 292,238 Z" fill="#E05A2B" stroke="#2A211C" stroke-width="2"/>
'@
    emblem    = @'
    <rect x="146" y="214" width="20" height="20" rx="4" fill="{E6}" stroke="#2A211C" stroke-width="2"/>
    <path d="M 156,219 L 163,224 L 156,229 L 149,224 Z" fill="#2A211C"/>
'@
    fx        = ''
    shade     = ''
    ink       = ''
    map       = @{ E1 = '#EADBB8'; E2 = '#E05A2B'; E3 = '#8A5A32'; E4 = '#C9A227'; E5 = '#B07A3A'; E6 = '#E05A2B' }
}

$fireT2 = @{
    title     = 'Hoa Mieu (cat_fire) — Cap 2 Trung cap (chibi): giap da mong, cung lua'
    backBack  = @'
    <path d="M 118,206 C 100,232 96,256 100,272 L 214,272 C 218,254 212,226 194,204 Z" fill="#D8472B" stroke="#2A211C" stroke-width="3"/>
'@
    backFront = @'
    <path d="M 64,194 L 88,188 L 94,240 L 70,246 Z" fill="#7A4A2C" stroke="#2A211C" stroke-width="2.6"/>
    <path d="M 70,190 L 62,164" stroke="#2A211C" stroke-width="4.5" stroke-linecap="round"/>
    <path d="M 82,188 L 80,160" stroke="#2A211C" stroke-width="4.5" stroke-linecap="round"/>
    <path d="M 94,190 L 94,164" stroke="#2A211C" stroke-width="4.5" stroke-linecap="round"/>
    <path d="M 62,172 C 54,162 56,152 64,148 C 64,158 68,164 74,166 Z" fill="#FF8A2B" stroke="#2A211C" stroke-width="1.8"/>
    <path d="M 80,168 C 74,158 78,150 86,148 C 84,158 86,164 90,168 Z" fill="#FF8A2B" stroke="#2A211C" stroke-width="1.8"/>
    <path d="M 94,170 C 90,162 92,154 100,152 C 98,160 100,164 104,168 Z" fill="#FFD27A" stroke="#2A211C" stroke-width="1.8"/>
    <path d="M 74,196 C 68,188 62,180 56,174 C 54,186 60,196 70,202 Z" fill="#FF8A2B" stroke="#2A211C" stroke-width="1.8"/>
'@
    outfit    = @'
    <path d="M 126,198 C 114,214 114,250 120,268 L 190,268 C 196,250 196,214 184,198 Z" fill="{E1}" stroke="#2A211C" stroke-width="3"/>
    <path d="M 140,206 L 156,238 L 172,206" fill="none" stroke="{E2}" stroke-width="4"/>
    <path d="M 128,206 C 108,192 84,198 76,216 C 90,234 114,236 130,222 Z" fill="{E3}" stroke="#2A211C" stroke-width="3"/>
    <path d="M 184,206 C 204,192 228,198 236,216 C 222,234 198,236 182,222 Z" fill="{E3}" stroke="#2A211C" stroke-width="3"/>
    <rect x="116" y="244" width="78" height="12" rx="4" fill="{E2}" stroke="#2A211C" stroke-width="2.5"/>
    <rect x="148" y="242" width="14" height="16" rx="3" fill="#C9A227" stroke="#2A211C" stroke-width="2"/>
'@
    arms      = $ArmsHold
    weapon    = @'
    <path d="M 236,168 C 276,194 276,268 236,292" fill="none" stroke="#2A211C" stroke-width="12" stroke-linecap="round"/>
    <path d="M 236,168 C 276,194 276,268 236,292" fill="none" stroke="{E4}" stroke-width="7" stroke-linecap="round"/>
    <path d="M 236,168 L 236,292" fill="none" stroke="#2A211C" stroke-width="1.6"/>
    <path d="M 248,186 C 252,160 272,148 284,160 C 272,170 260,180 254,190 Z" fill="{E5}" stroke="#2A211C" stroke-width="2"/>
    <path d="M 254,182 C 258,166 268,158 276,162 C 268,170 260,178 256,186 Z" fill="{E6}"/>
    <path d="M 250,276 C 258,290 276,296 288,288 C 276,282 264,276 256,268 Z" fill="{E5}" stroke="#2A211C" stroke-width="2"/>
    <path d="M 250,232 L 294,224" stroke="#2A211C" stroke-width="5.5" stroke-linecap="round"/>
    <path d="M 250,232 L 294,224" stroke="#C9A227" stroke-width="3" stroke-linecap="round"/>
    <path d="M 290,206 C 306,200 316,212 310,226 C 300,236 288,232 284,222 Z" fill="{E5}" stroke="#2A211C" stroke-width="2.2"/>
    <path d="M 294,214 C 302,210 308,214 307,222 C 302,226 296,226 292,220 Z" fill="{E6}"/>
'@
    emblem    = @'
    <rect x="144" y="212" width="24" height="24" rx="4" fill="{E7}" stroke="#2A211C" stroke-width="2"/>
    <path d="M 156,218 L 164,224 L 156,230 L 148,224 Z" fill="#2A211C"/>
'@
    fx        = @'
    <circle cx="86" cy="286" r="4" fill="#FFC24A" stroke="#2A211C" stroke-width="1.6"/>
    <circle cx="230" cy="294" r="3.4" fill="#FFC24A" stroke="#2A211C" stroke-width="1.6"/>
    <circle cx="112" cy="296" r="3" fill="#FFD27A" stroke="#2A211C" stroke-width="1.6"/>
'@
    shade     = ''
    ink       = ''
    map       = @{ E1 = '#9A5A30'; E2 = '#5E3A20'; E3 = '#C98A3A'; E4 = '#B07A3A'; E5 = '#FF8A2B'; E6 = '#FFD27A'; E7 = '#C8452B' }
}

$fireT3 = @{
    title     = 'Hoa Mieu (cat_fire) — Cap 3 Tien hoa Toi thuong (chibi): Phuong Hoang Chien Binh, canh lua'
    backBack  = @'
    <circle cx="156" cy="226" r="98" fill="#FFB24A" opacity="0.22"/>
    <path d="M 120,204 C 88,168 54,150 22,152 C 42,172 54,192 60,214 C 42,212 26,220 16,234 C 48,240 88,232 120,222 Z" fill="#FF8A2B" stroke="#2A211C" stroke-width="3"/>
    <path d="M 114,208 C 88,182 60,166 34,162 C 52,176 62,190 66,206 C 54,204 44,206 32,214 C 58,220 90,216 114,212 Z" fill="#FFD27A"/>
    <path d="M 192,204 C 224,168 258,150 290,152 C 270,172 258,192 252,214 C 270,212 286,220 296,234 C 264,240 224,232 192,222 Z" fill="#FF8A2B" stroke="#2A211C" stroke-width="3"/>
    <path d="M 198,208 C 224,182 252,166 278,162 C 260,176 250,190 246,206 C 258,204 268,206 280,214 C 254,220 222,216 198,212 Z" fill="#FFD27A"/>
'@
    backFront = @'
    <path d="M 74,196 C 58,186 46,170 52,150 C 62,162 72,168 82,168 C 72,154 76,138 90,128 C 90,144 96,154 98,164 C 108,158 118,162 124,170 C 108,184 90,198 74,196 Z" fill="#FF8A2B" stroke="#2A211C" stroke-width="2.4"/>
    <path d="M 74,186 C 64,178 60,164 62,152 C 70,164 80,172 86,178 C 92,174 98,174 102,178 C 94,186 84,190 76,190 Z" fill="#FFD27A"/>
    <circle cx="42" cy="182" r="4" fill="#FFC24A" stroke="#2A211C" stroke-width="1.6"/>
    <circle cx="286" cy="196" r="4" fill="#FFC24A" stroke="#2A211C" stroke-width="1.6"/>
'@
    outfit    = @'
    <path d="M 126,198 C 114,214 114,250 120,268 L 190,268 C 196,250 196,214 184,198 Z" fill="{E1}" stroke="#2A211C" stroke-width="3"/>
    <path d="M 132,204 C 142,216 170,216 180,204 C 176,224 142,224 132,204 Z" fill="{E2}"/>
    <path d="M 118,266 C 126,256 136,256 142,264 C 148,254 160,252 168,260 C 176,254 186,256 192,266 L 190,268 L 120,268 Z" fill="{E3}" stroke="#2A211C" stroke-width="2.5"/>
    <path d="M 128,206 C 108,196 88,200 76,214 C 84,224 96,228 106,226 C 96,234 88,244 84,254 C 100,252 116,244 128,232 Z" fill="{E3}" stroke="#2A211C" stroke-width="3"/>
    <path d="M 184,206 C 204,196 224,200 236,214 C 228,224 216,228 206,226 C 216,234 224,244 228,254 C 212,252 196,244 184,232 Z" fill="{E3}" stroke="#2A211C" stroke-width="3"/>
    <rect x="116" y="244" width="78" height="12" rx="4" fill="{E4}" stroke="#2A211C" stroke-width="2.5"/>
    <rect x="148" y="242" width="14" height="16" rx="3" fill="#FFF3C0" stroke="#2A211C" stroke-width="2"/>
'@
    arms      = $ArmsHold
    weapon    = @'
    <path d="M 138,76 C 130,52 138,32 154,22 C 148,40 150,58 158,74 Z" fill="#FF8A2B" stroke="#2A211C" stroke-width="2.5"/>
    <path d="M 156,72 C 154,48 166,30 182,24 C 174,42 170,58 168,74 Z" fill="#FFD27A" stroke="#2A211C" stroke-width="2.5"/>
    <path d="M 172,78 C 178,58 192,46 206,44 C 194,58 186,70 182,84 Z" fill="#FF8A2B" stroke="#2A211C" stroke-width="2.5"/>
    <path d="M 232,164 C 282,192 282,272 232,298" fill="none" stroke="#2A211C" stroke-width="14" stroke-linecap="round"/>
    <path d="M 232,164 C 282,192 282,272 232,298" fill="none" stroke="{E5}" stroke-width="8" stroke-linecap="round"/>
    <path d="M 232,164 L 232,298" fill="none" stroke="#2A211C" stroke-width="1.8"/>
    <path d="M 248,182 C 252,154 274,140 288,152 C 274,166 262,178 256,190 Z" fill="{E3}" stroke="#2A211C" stroke-width="2.2"/>
    <path d="M 254,178 C 258,160 272,152 282,156 C 272,166 262,174 258,184 Z" fill="{E6}"/>
    <path d="M 250,280 C 262,294 280,300 294,290 C 280,284 266,278 256,268 Z" fill="{E3}" stroke="#2A211C" stroke-width="2.2"/>
    <path d="M 248,230 L 296,220" stroke="#2A211C" stroke-width="6" stroke-linecap="round"/>
    <path d="M 248,230 L 296,220" stroke="#F5C64A" stroke-width="3.2" stroke-linecap="round"/>
    <path d="M 290,196 C 308,188 318,202 312,220 C 300,232 286,226 282,214 Z" fill="{E3}" stroke="#2A211C" stroke-width="2.4"/>
    <path d="M 296,206 C 306,200 312,206 310,216 C 304,222 296,222 292,214 Z" fill="{E6}"/>
'@
    emblem    = @'
    <rect x="142" y="210" width="28" height="28" rx="5" fill="#F5C64A" stroke="#2A211C" stroke-width="2"/>
    <rect x="146" y="214" width="20" height="20" rx="3" fill="#C8452B" stroke="#2A211C" stroke-width="1.8"/>
    <path d="M 156,218 L 163,224 L 156,230 L 149,224 Z" fill="#2A211C"/>
'@
    fx        = @'
    <path d="M 92,292 C 100,276 116,270 132,274 C 122,280 114,288 110,296 Z" fill="#FF8A2B" stroke="#2A211C" stroke-width="2"/>
    <path d="M 200,294 C 208,280 222,276 234,280 C 226,286 220,292 216,298 Z" fill="#FF8A2B" stroke="#2A211C" stroke-width="2"/>
    <path d="M 104,140 l 3,8 l 8,3 l -8,3 l -3,8 l -3,-8 l -8,-3 l 8,-3 Z" fill="#FFF3C0" stroke="#2A211C" stroke-width="1.2"/>
    <path d="M 226,120 l 3,8 l 8,3 l -8,3 l -3,8 l -3,-8 l -8,-3 l 8,-3 Z" fill="#FFF3C0" stroke="#2A211C" stroke-width="1.2"/>
    <circle cx="70" cy="262" r="4" fill="#FFC24A" stroke="#2A211C" stroke-width="1.6"/>
'@
    shade     = ''
    ink       = ''
    map       = @{ E1 = '#E8912E'; E2 = '#F5C64A'; E3 = '#FF8A2B'; E4 = '#C43A22'; E5 = '#E8B33A'; E6 = '#FFF3C0' }
}

$fire = @{
    id = 'fire'; fur = '#F0A046'; furDark = '#D2762A'; cream = '#FCEBD2'; innerEar = '#F2A79A'; iris = '#E8A020'; nose = '#E08E84'
    earsSvg = $EarsPointy; fluff = ''; mark = $fireMark; tailSvg = $fireTail; legsSvg = $null
    tiers = @($fireT1, $fireT2, $fireT3)
}

# ============================================================
# THUY MIEU (cat_water) — phap su bang, Ba Tu trang, NU
# ============================================================
$waterTail = @'
    <path d="M 124,254 C 100,284 60,276 50,244 C 44,222 56,204 74,200" fill="none" stroke="#2A211C" stroke-width="29" stroke-linecap="round"/>
    <path d="M 124,254 C 100,284 60,276 50,244 C 44,222 56,204 74,200" fill="none" stroke="{FUR}" stroke-width="22" stroke-linecap="round"/>
    <path d="M 46,234 C 34,240 30,252 34,260 C 42,250 46,244 50,240 Z" fill="{FUR}" stroke="#2A211C" stroke-width="2"/>
    <path d="M 58,206 C 46,200 36,204 34,214 C 44,216 52,214 58,206 Z" fill="{FUR}" stroke="#2A211C" stroke-width="2"/>
'@
$waterFluff = @'
    <path d="M 94,152 L 72,160 L 96,170 Z" fill="{FUR}" stroke="#2A211C" stroke-width="2.4"/>
    <path d="M 218,152 L 240,160 L 216,170 Z" fill="{FUR}" stroke="#2A211C" stroke-width="2.4"/>
    <path d="M 144,76 C 146,58 168,54 174,70 C 164,76 152,78 144,76 Z" fill="{FUR}" stroke="#2A211C" stroke-width="2.4"/>
'@

$waterT1 = @{
    title     = 'Thuy Mieu (cat_water) — Cap 1 Tan thu (chibi): phap su bang, truong go co tinh the'
    backBack  = ''
    backFront = @'
    <path d="M 78,208 C 90,214 102,224 106,236 C 94,234 82,224 78,208 Z" fill="{E6}" stroke="#2A211C" stroke-width="2.2"/>
    <path d="M 78,208 C 68,212 60,220 58,230 C 68,230 76,222 78,208 Z" fill="{E6}" stroke="#2A211C" stroke-width="2.2"/>
    <circle cx="79" cy="207" r="5" fill="{E5}" stroke="#2A211C" stroke-width="2"/>
'@
    outfit    = @'
    <path d="M 126,198 C 114,214 114,250 120,268 L 190,268 C 196,250 196,214 184,198 Z" fill="{E1}" stroke="#2A211C" stroke-width="3"/>
    <path d="M 130,204 C 142,214 170,214 182,204 C 178,222 144,222 130,204 Z" fill="{E2}"/>
    <path d="M 120,260 L 190,260" fill="none" stroke="{E2}" stroke-width="4"/>
    <rect x="116" y="244" width="78" height="11" rx="4" fill="{E3}" stroke="#2A211C" stroke-width="2.5"/>
'@
    arms      = $ArmsHold
    weapon    = @'
    <path d="M 244,274 L 244,148" fill="none" stroke="#2A211C" stroke-width="11" stroke-linecap="round"/>
    <path d="M 244,274 L 244,148" fill="none" stroke="{E4}" stroke-width="6" stroke-linecap="round"/>
    <path d="M 244,102 L 257,128 L 244,154 L 231,128 Z" fill="{E5}" stroke="#2A211C" stroke-width="2.6"/>
    <path d="M 244,110 L 244,146" fill="none" stroke="#FFFFFF" stroke-width="2" opacity="0.85"/>
    <path d="M 238,128 L 250,128" fill="none" stroke="#FFFFFF" stroke-width="1.6" opacity="0.7"/>
'@
    emblem    = @'
    <rect x="146" y="214" width="20" height="20" rx="5" fill="{E7}" stroke="#2A211C" stroke-width="2"/>
    <circle cx="156" cy="224" r="5" fill="#2A211C"/>
'@
    fx        = @'
    <path d="M 106,138 l 3,8 l 8,3 l -8,3 l -3,8 l -3,-8 l -8,-3 l 8,-3 Z" fill="#EAF7FF" stroke="#2A211C" stroke-width="1.2"/>
'@
    shade     = ''
    ink       = ''
    map       = @{ E1 = '#B9DAEA'; E2 = '#EAF6FC'; E3 = '#5E93C4'; E4 = '#A9743A'; E5 = '#8FD3E8'; E6 = '#5E93C4'; E7 = '#2E7F9B' }
}

$waterT2 = @{
    title     = 'Thuy Mieu (cat_water) — Cap 2 Trung cap (chibi): ao choang xanh, vong dau, truong bang'
    backBack  = @'
    <path d="M 120,206 C 100,234 96,258 100,274 L 214,274 C 218,256 212,228 194,204 Z" fill="#4E86BE" stroke="#2A211C" stroke-width="3"/>
'@
    backFront = @'
    <path d="M 78,208 C 90,214 102,224 106,236 C 94,234 82,224 78,208 Z" fill="#9FC4DE" stroke="#2A211C" stroke-width="2.2"/>
    <path d="M 78,208 C 68,212 60,220 58,230 C 68,230 76,222 78,208 Z" fill="#9FC4DE" stroke="#2A211C" stroke-width="2.2"/>
    <circle cx="79" cy="207" r="5" fill="#8FD3E8" stroke="#2A211C" stroke-width="2"/>
    <path d="M 212,112 L 220,126 L 212,140 L 204,126 Z" fill="#CFEAF6" stroke="#2A211C" stroke-width="2"/>
'@
    outfit    = @'
    <path d="M 126,198 C 114,214 114,250 120,268 L 190,268 C 196,250 196,214 184,198 Z" fill="{E1}" stroke="#2A211C" stroke-width="3"/>
    <path d="M 130,204 C 142,216 170,216 182,204 C 178,224 144,224 130,204 Z" fill="{E2}"/>
    <path d="M 126,208 C 114,206 104,212 100,224 C 108,234 122,236 130,228 Z" fill="{E3}" stroke="#2A211C" stroke-width="3"/>
    <path d="M 186,208 C 198,206 208,212 212,224 C 204,234 190,236 182,228 Z" fill="{E3}" stroke="#2A211C" stroke-width="3"/>
    <path d="M 120,260 L 190,260" fill="none" stroke="{E2}" stroke-width="4"/>
    <rect x="116" y="244" width="78" height="12" rx="4" fill="{E4}" stroke="#2A211C" stroke-width="2.5"/>
'@
    arms      = $ArmsHold
    weapon    = @'
    <path d="M 128,86 C 142,78 170,78 184,86" fill="none" stroke="#C8D8E6" stroke-width="6" stroke-linecap="round"/>
    <circle cx="156" cy="84" r="6" fill="#8FD3E8" stroke="#2A211C" stroke-width="1.8"/>
    <path d="M 246,276 L 246,144" fill="none" stroke="#2A211C" stroke-width="12" stroke-linecap="round"/>
    <path d="M 246,276 L 246,144" fill="none" stroke="{E5}" stroke-width="7" stroke-linecap="round"/>
    <path d="M 246,90 L 263,124 L 246,158 L 229,124 Z" fill="#A8E0F0" stroke="#2A211C" stroke-width="2.6"/>
    <path d="M 246,100 L 246,148" fill="none" stroke="#FFFFFF" stroke-width="2.2" opacity="0.85"/>
    <path d="M 239,124 L 253,124" fill="none" stroke="#FFFFFF" stroke-width="1.8" opacity="0.7"/>
    <path d="M 280,116 L 288,130 L 280,144 L 272,130 Z" fill="#CFEAF6" stroke="#2A211C" stroke-width="2"/>
    <path d="M 214,148 L 220,160 L 214,172 L 208,160 Z" fill="#CFEAF6" stroke="#2A211C" stroke-width="2"/>
'@
    emblem    = @'
    <rect x="144" y="212" width="24" height="24" rx="6" fill="{E6}" stroke="#2A211C" stroke-width="2"/>
    <circle cx="156" cy="224" r="6" fill="#2A211C"/>
'@
    fx        = @'
    <ellipse cx="112" cy="288" rx="18" ry="8" fill="#FFFFFF" opacity="0.75"/>
    <ellipse cx="204" cy="290" rx="16" ry="7" fill="#FFFFFF" opacity="0.75"/>
    <path d="M 96,150 l 3,8 l 8,3 l -8,3 l -3,8 l -3,-8 l -8,-3 l 8,-3 Z" fill="#EAF7FF" stroke="#2A211C" stroke-width="1.2"/>
'@
    shade     = ''
    ink       = ''
    map       = @{ E1 = '#4E86BE'; E2 = '#DDEEF8'; E3 = '#C8D8E6'; E4 = '#2F5F92'; E5 = '#9FC4DE'; E6 = '#2E7F9B' }
}

$waterT3 = @{
    title     = 'Thuy Mieu (cat_water) — Cap 3 Tien hoa Toi thuong (chibi): Long Nu Bien Ca, vuong mien bang, kiem bang'
    backBack  = @'
    <circle cx="156" cy="226" r="98" fill="#9AD8F0" opacity="0.20"/>
    <path d="M 118,206 C 92,234 84,262 88,288 C 116,280 140,288 156,298 C 172,288 196,280 224,288 C 228,262 220,234 194,206 Z" fill="#7FB8E6" stroke="#2A211C" stroke-width="3"/>
'@
    backFront = @'
    <path d="M 74,276 A 82,22 0 0 1 238,276" fill="none" stroke="#2A211C" stroke-width="15"/>
    <path d="M 74,276 A 82,22 0 0 1 238,276" fill="none" stroke="#7FC4C9" stroke-width="9"/>
    <path d="M 212,116 L 222,132 L 212,148 L 202,132 Z" fill="#CFEAF6" stroke="#2A211C" stroke-width="2.2"/>
    <path d="M 92,120 L 100,134 L 92,148 L 84,134 Z" fill="#CFEAF6" stroke="#2A211C" stroke-width="2.2"/>
'@
    outfit    = @'
    <path d="M 126,198 C 114,214 114,250 120,268 L 190,268 C 196,250 196,214 184,198 Z" fill="{E1}" stroke="#2A211C" stroke-width="3"/>
    <path d="M 132,204 C 142,216 170,216 180,204 C 176,224 142,224 132,204 Z" fill="{E2}"/>
    <path d="M 126,206 C 112,198 96,202 88,214 C 98,224 114,226 126,218 Z" fill="{E4}" stroke="#2A211C" stroke-width="3"/>
    <path d="M 184,206 C 198,198 214,202 222,214 C 212,224 196,226 184,218 Z" fill="{E4}" stroke="#2A211C" stroke-width="3"/>
    <path d="M 120,262 C 132,270 142,262 156,268 C 170,262 180,270 190,262 L 190,268 L 120,268 Z" fill="{E3}" stroke="#2A211C" stroke-width="2"/>
    <rect x="116" y="244" width="78" height="11" rx="4" fill="{E2}" stroke="#2A211C" stroke-width="2.5"/>
'@
    arms      = $ArmsHold
    weapon    = @'
    <path d="M 122,84 L 136,48 L 148,78 L 156,42 L 166,78 L 178,48 L 192,84 C 172,74 142,74 122,84 Z" fill="#CFEAF6" stroke="#2A211C" stroke-width="2.5"/>
    <circle cx="156" cy="72" r="4.6" fill="#5FC0DC" stroke="#2A211C" stroke-width="1.6"/>
    <circle cx="136" cy="70" r="3.4" fill="#5FC0DC" stroke="#2A211C" stroke-width="1.4"/>
    <circle cx="178" cy="70" r="3.4" fill="#5FC0DC" stroke="#2A211C" stroke-width="1.4"/>
    <path d="M 250,224 L 292,140 L 304,152 L 262,236 Z" fill="#9AD8F0" opacity="0.55"/>
    <path d="M 244,224 L 272,236" fill="none" stroke="#2A211C" stroke-width="11" stroke-linecap="round"/>
    <path d="M 244,224 L 272,236" fill="none" stroke="#C8D8E6" stroke-width="6" stroke-linecap="round"/>
    <path d="M 252,220 L 266,234 L 300,152 L 286,140 Z" fill="#DCF2FA" stroke="#2A211C" stroke-width="2.6"/>
    <path d="M 259,227 L 293,152" fill="none" stroke="#8FD3E8" stroke-width="3"/>
    <path d="M 240,240 L 252,250" fill="none" stroke="#2A211C" stroke-width="9" stroke-linecap="round"/>
    <path d="M 240,240 L 252,250" fill="none" stroke="#9FC4DE" stroke-width="5" stroke-linecap="round"/>
'@
    emblem    = @'
    <rect x="142" y="210" width="28" height="28" rx="7" fill="#7FC4C9" stroke="#2A211C" stroke-width="2"/>
    <rect x="146" y="214" width="20" height="20" rx="5" fill="#2E7F9B" stroke="#2A211C" stroke-width="1.8"/>
    <circle cx="156" cy="224" r="5.5" fill="#2A211C"/>
'@
    fx        = @'
    <path d="M 74,276 A 82,22 0 0 0 238,276" fill="none" stroke="#2A211C" stroke-width="15"/>
    <path d="M 74,276 A 82,22 0 0 0 238,276" fill="none" stroke="#7FC4C9" stroke-width="9"/>
    <path d="M 156,286 l 3,8 l 8,3 l -8,3 l -3,8 l -3,-8 l -8,-3 l 8,-3 Z" fill="#EAF7FF" stroke="#2A211C" stroke-width="1.2"/>
    <path d="M 100,146 l 3,8 l 8,3 l -8,3 l -3,8 l -3,-8 l -8,-3 l 8,-3 Z" fill="#EAF7FF" stroke="#2A211C" stroke-width="1.2"/>
    <path d="M 226,158 l 3,7 l 7,3 l -7,3 l -3,7 l -3,-7 l -7,-3 l 7,-3 Z" fill="#EAF7FF" stroke="#2A211C" stroke-width="1.2"/>
'@
    shade     = ''
    ink       = ''
    map       = @{ E1 = '#9CCBF0'; E2 = '#DDEEF8'; E3 = '#CFEAF6'; E4 = '#7FC4C9' }
}

$water = @{
    id = 'water'; fur = '#F6F1E6'; furDark = '#DCD5C4'; cream = '#FFFCF2'; innerEar = '#F0B9B4'; iris = '#35A8B8'; nose = '#E08E84'
    earsSvg = $EarsRound; fluff = $waterFluff; mark = ''; tailSvg = $waterTail; legsSvg = $null
    tiers = @($waterT1, $waterT2, $waterT3)
}

# ============================================================
# MOC MIEU (cat_wood) — dao si rung, meo muop ta, NU
# ============================================================
$woodTail = @'
    <path d="M 126,252 C 104,282 68,272 58,244 C 52,224 60,204 78,200" fill="none" stroke="#2A211C" stroke-width="17" stroke-linecap="round"/>
    <path d="M 126,252 C 104,282 68,272 58,244 C 52,224 60,204 78,200" fill="none" stroke="{FUR}" stroke-width="10" stroke-linecap="round"/>
    <path d="M 60,206 C 46,198 34,202 32,214 C 44,218 54,214 60,206 Z" fill="#6AA04A" stroke="#2A211C" stroke-width="2"/>
    <path d="M 66,238 C 54,238 44,244 42,254 C 54,256 62,250 66,238 Z" fill="#6AA04A" stroke="#2A211C" stroke-width="2"/>
'@
$woodMark = @'
    <path d="M 138,82 L 146,98" fill="none" stroke="{FURD}" stroke-width="6" stroke-linecap="round"/>
    <path d="M 156,78 L 156,98" fill="none" stroke="{FURD}" stroke-width="6" stroke-linecap="round"/>
    <path d="M 174,82 L 166,98" fill="none" stroke="{FURD}" stroke-width="6" stroke-linecap="round"/>
    <path d="M 100,150 C 106,154 112,156 120,156" fill="none" stroke="{FURD}" stroke-width="5" stroke-linecap="round"/>
    <path d="M 212,150 C 206,154 200,156 192,156" fill="none" stroke="{FURD}" stroke-width="5" stroke-linecap="round"/>
'@

$woodT1 = @{
    title     = 'Moc Mieu (cat_wood) — Cap 1 Tan thu (chibi): dao si rung, ao la, truong mam la'
    backBack  = ''
    backFront = ''
    outfit    = @'
    <path d="M 126,198 C 114,214 114,250 120,268 L 190,268 C 196,250 196,214 184,198 Z" fill="{E1}" stroke="#2A211C" stroke-width="3"/>
    <path d="M 132,206 C 122,200 112,204 108,214 C 118,220 128,218 134,212 Z" fill="{E2}" stroke="#2A211C" stroke-width="2.4"/>
    <path d="M 180,206 C 190,200 200,204 204,214 C 194,220 184,218 178,212 Z" fill="{E2}" stroke="#2A211C" stroke-width="2.4"/>
    <rect x="116" y="244" width="78" height="12" rx="4" fill="{E3}" stroke="#2A211C" stroke-width="2.5"/>
    <rect x="148" y="242" width="14" height="16" rx="3" fill="#C9A227" stroke="#2A211C" stroke-width="2"/>
'@
    arms      = $ArmsHold
    weapon    = @'
    <path d="M 244,272 L 244,152" fill="none" stroke="#2A211C" stroke-width="11" stroke-linecap="round"/>
    <path d="M 244,272 L 244,152" fill="none" stroke="{E4}" stroke-width="6" stroke-linecap="round"/>
    <path d="M 244,152 C 226,142 212,148 210,160 C 226,164 238,160 244,152 Z" fill="{E5}" stroke="#2A211C" stroke-width="2.2"/>
    <path d="M 244,152 C 262,138 278,142 280,156 C 266,162 252,160 244,152 Z" fill="{E5}" stroke="#2A211C" stroke-width="2.2"/>
    <path d="M 244,152 C 244,130 254,118 266,112 C 266,128 258,142 244,152 Z" fill="{E5}" stroke="#2A211C" stroke-width="2.2"/>
'@
    emblem    = @'
    <circle cx="156" cy="216" r="4.2" fill="#F5EFD4" stroke="#2A211C" stroke-width="1.4"/>
    <circle cx="163" cy="220" r="4.2" fill="#F5EFD4" stroke="#2A211C" stroke-width="1.4"/>
    <circle cx="160" cy="228" r="4.2" fill="#F5EFD4" stroke="#2A211C" stroke-width="1.4"/>
    <circle cx="152" cy="228" r="4.2" fill="#F5EFD4" stroke="#2A211C" stroke-width="1.4"/>
    <circle cx="149" cy="220" r="4.2" fill="#F5EFD4" stroke="#2A211C" stroke-width="1.4"/>
    <circle cx="156" cy="223" r="3.4" fill="#C9A227" stroke="#2A211C" stroke-width="1.4"/>
'@
    fx        = ''
    shade     = ''
    ink       = ''
    map       = @{ E1 = '#7FAE55'; E2 = '#96C266'; E3 = '#8E6A3C'; E4 = '#A9743A'; E5 = '#7FAE55' }
}

$woodT2 = @{
    title     = 'Moc Mieu (cat_wood) — Cap 2 Trung cap (chibi): giap la, canh nhanh, truong hoa'
    backBack  = @'
    <path d="M 106,206 C 86,224 74,246 74,268 C 96,262 112,246 120,224 Z" fill="#5E9440" stroke="#2A211C" stroke-width="2.6"/>
    <path d="M 206,206 C 226,224 238,246 238,268 C 216,262 200,246 192,224 Z" fill="#5E9440" stroke="#2A211C" stroke-width="2.6"/>
'@
    backFront = ''
    outfit    = @'
    <path d="M 126,198 C 114,214 114,250 120,268 L 190,268 C 196,250 196,214 184,198 Z" fill="{E1}" stroke="#2A211C" stroke-width="3"/>
    <path d="M 126,208 C 112,196 92,200 84,214 C 94,228 114,230 128,220 Z" fill="{E2}" stroke="#2A211C" stroke-width="3"/>
    <path d="M 186,208 C 200,196 220,200 228,214 C 218,228 198,230 184,220 Z" fill="{E2}" stroke="#2A211C" stroke-width="3"/>
    <path d="M 120,266 C 128,256 138,256 144,264 C 150,254 162,252 170,260 C 178,254 186,256 192,266 L 190,268 L 120,268 Z" fill="{E2}" stroke="#2A211C" stroke-width="2.4"/>
    <rect x="116" y="244" width="78" height="12" rx="4" fill="{E3}" stroke="#2A211C" stroke-width="2.5"/>
    <rect x="148" y="242" width="14" height="16" rx="3" fill="#C9A227" stroke="#2A211C" stroke-width="2"/>
'@
    arms      = $ArmsHold
    weapon    = @'
    <path d="M 108,88 C 88,74 80,54 88,38 C 96,56 104,68 118,78 Z" fill="#9A7A4A" stroke="#2A211C" stroke-width="2.4"/>
    <path d="M 204,88 C 224,74 232,54 224,38 C 216,56 208,68 194,78 Z" fill="#9A7A4A" stroke="#2A211C" stroke-width="2.4"/>
    <path d="M 244,274 L 244,146" fill="none" stroke="#2A211C" stroke-width="12" stroke-linecap="round"/>
    <path d="M 244,274 L 244,146" fill="none" stroke="{E4}" stroke-width="7" stroke-linecap="round"/>
    <path d="M 244,150 C 222,138 206,146 204,160 C 224,166 238,160 244,150 Z" fill="{E5}" stroke="#2A211C" stroke-width="2.2"/>
    <path d="M 244,150 C 266,134 284,140 286,156 C 270,164 254,160 244,150 Z" fill="{E5}" stroke="#2A211C" stroke-width="2.2"/>
    <path d="M 244,150 C 244,124 256,110 270,104 C 270,122 260,138 244,150 Z" fill="{E5}" stroke="#2A211C" stroke-width="2.2"/>
    <circle cx="212" cy="150" r="6" fill="#F5EFD4" stroke="#2A211C" stroke-width="1.8"/>
    <circle cx="212" cy="150" r="2.4" fill="#C9A227"/>
    <circle cx="282" cy="146" r="6" fill="#F5EFD4" stroke="#2A211C" stroke-width="1.8"/>
    <circle cx="282" cy="146" r="2.4" fill="#C9A227"/>
'@
    emblem    = @'
    <circle cx="156" cy="213" r="5.2" fill="#F5EFD4" stroke="#2A211C" stroke-width="1.5"/>
    <circle cx="165" cy="218" r="5.2" fill="#F5EFD4" stroke="#2A211C" stroke-width="1.5"/>
    <circle cx="161" cy="229" r="5.2" fill="#F5EFD4" stroke="#2A211C" stroke-width="1.5"/>
    <circle cx="151" cy="229" r="5.2" fill="#F5EFD4" stroke="#2A211C" stroke-width="1.5"/>
    <circle cx="147" cy="218" r="5.2" fill="#F5EFD4" stroke="#2A211C" stroke-width="1.5"/>
    <circle cx="156" cy="222" r="4" fill="#C9A227" stroke="#2A211C" stroke-width="1.5"/>
'@
    fx        = @'
    <path d="M 96,150 C 86,142 74,144 72,154 C 84,158 92,156 96,150 Z" fill="#86C05A" stroke="#2A211C" stroke-width="1.8"/>
    <path d="M 216,132 C 224,122 236,122 240,132 C 230,138 222,138 216,132 Z" fill="#86C05A" stroke="#2A211C" stroke-width="1.8"/>
'@
    shade     = ''
    ink       = ''
    map       = @{ E1 = '#6AA04A'; E2 = '#5E9440'; E3 = '#8E6A3C'; E4 = '#9A7A4A'; E5 = '#6AA04A' }
}

$woodT3 = @{
    title     = 'Moc Mieu (cat_wood) — Cap 3 Tien hoa Toi thuong (chibi): Co Thu Than, canh nhanh, day leo phat sang'
    backBack  = @'
    <circle cx="156" cy="226" r="98" fill="#B8E070" opacity="0.22"/>
    <path d="M 100,206 C 70,196 46,206 36,228 C 52,240 74,240 96,230 C 74,246 62,264 60,282 C 84,276 104,258 116,234 Z" fill="#4E8A3A" stroke="#2A211C" stroke-width="3"/>
    <path d="M 212,206 C 242,196 266,206 276,228 C 260,240 238,240 216,230 C 238,246 250,264 252,282 C 228,276 208,258 196,234 Z" fill="#4E8A3A" stroke="#2A211C" stroke-width="3"/>
'@
    backFront = @'
    <path d="M 92,262 C 110,240 138,244 150,264 C 162,244 190,240 208,262" fill="none" stroke="#2A211C" stroke-width="16" stroke-linecap="round"/>
    <path d="M 92,262 C 110,240 138,244 150,264 C 162,244 190,240 208,262" fill="none" stroke="#6EA84E" stroke-width="10" stroke-linecap="round"/>
'@
    outfit    = @'
    <path d="M 126,198 C 114,214 114,250 120,268 L 190,268 C 196,250 196,214 184,198 Z" fill="{E1}" stroke="#2A211C" stroke-width="3"/>
    <path d="M 126,208 C 110,194 88,198 80,214 C 92,230 112,232 128,220 Z" fill="{E2}" stroke="#2A211C" stroke-width="3"/>
    <path d="M 186,208 C 202,194 224,198 232,214 C 220,230 200,232 184,220 Z" fill="{E2}" stroke="#2A211C" stroke-width="3"/>
    <path d="M 120,266 C 128,256 138,256 144,264 C 150,254 162,252 170,260 C 178,254 186,256 192,266 L 190,268 L 120,268 Z" fill="{E2}" stroke="#2A211C" stroke-width="2.4"/>
    <path d="M 136,212 L 136,232" fill="none" stroke="{E3}" stroke-width="3.4"/>
    <path d="M 176,212 L 176,232" fill="none" stroke="{E3}" stroke-width="3.4"/>
    <path d="M 128,244 L 186,244" fill="none" stroke="{E3}" stroke-width="3.4"/>
    <rect x="116" y="246" width="78" height="12" rx="4" fill="#8E6A3C" stroke="#2A211C" stroke-width="2.5"/>
'@
    arms      = $ArmsHold
    weapon    = @'
    <path d="M 104,92 C 80,76 68,52 78,32 C 88,54 98,68 114,80 Z" fill="#8A6A45" stroke="#2A211C" stroke-width="2.6"/>
    <path d="M 208,92 C 232,76 244,52 234,32 C 224,54 214,68 198,80 Z" fill="#8A6A45" stroke="#2A211C" stroke-width="2.6"/>
    <path d="M 84,56 C 70,50 60,54 58,64 C 70,68 80,64 84,56 Z" fill="{E2}" stroke="#2A211C" stroke-width="2"/>
    <path d="M 228,56 C 242,50 252,54 254,64 C 242,68 232,64 228,56 Z" fill="{E2}" stroke="#2A211C" stroke-width="2"/>
    <path d="M 244,274 L 244,152" fill="none" stroke="#2A211C" stroke-width="13" stroke-linecap="round"/>
    <path d="M 244,274 L 244,152" fill="none" stroke="#8A6A45" stroke-width="8" stroke-linecap="round"/>
    <circle cx="244" cy="128" r="26" fill="{E4}" opacity="0.45"/>
    <circle cx="244" cy="128" r="16" fill="#B8E070" stroke="#2A211C" stroke-width="2.6"/>
    <path d="M 244,140 C 226,132 212,138 210,150 C 226,154 238,150 244,140 Z" fill="{E2}" stroke="#2A211C" stroke-width="2.2"/>
    <path d="M 244,140 C 262,128 278,132 280,146 C 266,152 252,150 244,140 Z" fill="{E2}" stroke="#2A211C" stroke-width="2.2"/>
    <circle cx="212" cy="142" r="5" fill="#F5EFD4" stroke="#2A211C" stroke-width="1.6"/>
    <circle cx="278" cy="138" r="5" fill="#F5EFD4" stroke="#2A211C" stroke-width="1.6"/>
'@
    emblem    = @'
    <circle cx="156" cy="211" r="5.6" fill="#F5EFD4" stroke="#2A211C" stroke-width="1.5"/>
    <circle cx="166" cy="217" r="5.6" fill="#F5EFD4" stroke="#2A211C" stroke-width="1.5"/>
    <circle cx="162" cy="229" r="5.6" fill="#F5EFD4" stroke="#2A211C" stroke-width="1.5"/>
    <circle cx="150" cy="229" r="5.6" fill="#F5EFD4" stroke="#2A211C" stroke-width="1.5"/>
    <circle cx="146" cy="217" r="5.6" fill="#F5EFD4" stroke="#2A211C" stroke-width="1.5"/>
    <circle cx="156" cy="221" r="4.4" fill="#C9A227" stroke="#2A211C" stroke-width="1.5"/>
'@
    fx        = @'
    <circle cx="88" cy="292" r="6" fill="#F5EFD4" stroke="#2A211C" stroke-width="1.8"/>
    <circle cx="88" cy="292" r="2.4" fill="#C9A227"/>
    <circle cx="226" cy="294" r="6" fill="#F5EFD4" stroke="#2A211C" stroke-width="1.8"/>
    <circle cx="226" cy="294" r="2.4" fill="#C9A227"/>
    <path d="M 92,158 l 3,8 l 8,3 l -8,3 l -3,8 l -3,-8 l -8,-3 l 8,-3 Z" fill="#E4F7A8" stroke="#2A211C" stroke-width="1.2"/>
    <path d="M 232,186 l 3,7 l 7,3 l -7,3 l -3,7 l -3,-7 l -7,-3 l 7,-3 Z" fill="#E4F7A8" stroke="#2A211C" stroke-width="1.2"/>
'@
    shade     = ''
    ink       = ''
    map       = @{ E1 = '#4E8A3A'; E2 = '#5E9440'; E3 = '#C8E070'; E4 = '#D8F090' }
}

$wood = @{
    id = 'wood'; fur = '#B7B07A'; furDark = '#7A8A46'; cream = '#F3EDD2'; innerEar = '#D8B79A'; iris = '#9DC03C'; nose = '#D89A8A'
    earsSvg = $EarsPointy; fluff = ''; mark = $woodMark; tailSvg = $woodTail; legsSvg = $null
    tiers = @($woodT1, $woodT2, $woodT3)
}

# ============================================================
# KIM MIEU (cat_metal) — ky si kiem & khien, Anh long ngan xam, NAM
# ============================================================
$metalTail = @'
    <path d="M 124,254 C 100,282 64,274 54,244 C 48,224 58,206 74,202" fill="none" stroke="#2A211C" stroke-width="25" stroke-linecap="round"/>
    <path d="M 124,254 C 100,282 64,274 54,244 C 48,224 58,206 74,202" fill="none" stroke="{FUR}" stroke-width="18" stroke-linecap="round"/>
    <circle cx="74" cy="201" r="11" fill="{FUR}" stroke="#2A211C" stroke-width="2.6"/>
'@

$metalT1 = @{
    title     = 'Kim Mieu (cat_metal) — Cap 1 Tan thu (chibi): ky si tap su, khien go, kiem go'
    backBack  = ''
    backFront = ''
    outfit    = @'
    <path d="M 126,198 C 114,214 114,250 120,268 L 190,268 C 196,250 196,214 184,198 Z" fill="{E1}" stroke="#2A211C" stroke-width="3"/>
    <path d="M 128,200 C 116,216 116,246 120,264 L 142,264 C 136,240 136,216 144,202 Z" fill="{E2}" stroke="#2A211C" stroke-width="2.6"/>
    <path d="M 182,200 C 194,216 194,246 190,264 L 168,264 C 174,240 174,216 166,202 Z" fill="{E2}" stroke="#2A211C" stroke-width="2.6"/>
    <rect x="116" y="244" width="78" height="12" rx="4" fill="{E3}" stroke="#2A211C" stroke-width="2.5"/>
    <rect x="148" y="242" width="14" height="16" rx="3" fill="{E4}" stroke="#2A211C" stroke-width="2"/>
'@
    arms      = $ArmsHold
    weapon    = @'
    <circle cx="88" cy="248" r="31" fill="{E5}" stroke="#2A211C" stroke-width="3"/>
    <circle cx="88" cy="248" r="23" fill="none" stroke="{E6}" stroke-width="5"/>
    <circle cx="88" cy="248" r="10" fill="{E6}" stroke="#2A211C" stroke-width="2"/>
    <path d="M 88,242 L 94,253 L 82,253 Z" fill="#2A211C"/>
    <path d="M 252,220 L 266,234 L 294,156 L 282,146 Z" fill="#E4E9EC" stroke="#2A211C" stroke-width="2.6"/>
    <path d="M 258,226 L 286,154" fill="none" stroke="#B7C1C8" stroke-width="2.4"/>
    <path d="M 244,222 L 272,236" fill="none" stroke="#2A211C" stroke-width="10" stroke-linecap="round"/>
    <path d="M 244,222 L 272,236" fill="none" stroke="#B07A3A" stroke-width="5" stroke-linecap="round"/>
    <path d="M 240,242 L 250,234" fill="none" stroke="#2A211C" stroke-width="9" stroke-linecap="round"/>
    <path d="M 240,242 L 250,234" fill="none" stroke="#8A5A32" stroke-width="5" stroke-linecap="round"/>
'@
    emblem    = @'
    <rect x="146" y="212" width="20" height="20" rx="4" fill="{E7}" stroke="#2A211C" stroke-width="2"/>
    <path d="M 156,217 L 163,228 L 149,228 Z" fill="#2A211C"/>
'@
    fx        = ''
    shade     = ''
    ink       = ''
    map       = @{ E1 = '#D9CDB2'; E2 = '#8A5A32'; E3 = '#6B4A2F'; E4 = '#C9A227'; E5 = '#C99A54'; E6 = '#8A5A32'; E7 = '#C9A227' }
}

$metalT2 = @{
    title     = 'Kim Mieu (cat_metal) — Cap 2 Trung cap (chibi): giap thep, khien dien, kiem thep'
    backBack  = @'
    <path d="M 120,206 C 100,232 96,256 100,272 L 214,272 C 218,254 212,228 194,204 Z" fill="#F0E3C8" stroke="#2A211C" stroke-width="3"/>
    <path d="M 106,264 L 210,264" fill="none" stroke="#D9B44A" stroke-width="4"/>
'@
    backFront = ''
    outfit    = @'
    <path d="M 126,198 C 114,214 114,250 120,268 L 190,268 C 196,250 196,214 184,198 Z" fill="{E1}" stroke="#2A211C" stroke-width="3"/>
    <path d="M 128,206 C 112,194 90,198 82,214 C 92,230 114,232 128,220 Z" fill="{E2}" stroke="#2A211C" stroke-width="3"/>
    <path d="M 184,206 C 200,194 222,198 230,214 C 220,230 198,232 184,220 Z" fill="{E2}" stroke="#2A211C" stroke-width="3"/>
    <path d="M 156,208 L 166,226 L 156,244 L 146,226 Z" fill="{E3}" stroke="#2A211C" stroke-width="2.2"/>
    <path d="M 120,262 L 190,262" fill="none" stroke="{E3}" stroke-width="4"/>
    <rect x="116" y="246" width="78" height="12" rx="4" fill="{E4}" stroke="#2A211C" stroke-width="2.5"/>
    <rect x="148" y="244" width="14" height="16" rx="3" fill="{E5}" stroke="#2A211C" stroke-width="2"/>
'@
    arms      = $ArmsHold
    weapon    = @'
    <path d="M 90,204 C 114,204 124,226 124,250 C 124,272 104,288 90,294 C 76,288 56,272 56,250 C 56,226 66,204 90,204 Z" fill="{E6}" stroke="#2A211C" stroke-width="3"/>
    <path d="M 90,212 C 108,212 116,230 116,250 C 116,268 100,282 90,288 C 80,282 64,268 64,250 C 64,230 72,212 90,212 Z" fill="none" stroke="{E5}" stroke-width="4"/>
    <path d="M 90,234 L 101,250 L 79,250 Z" fill="#2A211C"/>
    <path d="M 128,86 C 142,80 170,80 184,86" fill="none" stroke="#C9D2D8" stroke-width="6" stroke-linecap="round"/>
    <circle cx="156" cy="86" r="5" fill="#D9B44A" stroke="#2A211C" stroke-width="1.8"/>
    <path d="M 250,216 L 266,232 L 300,150 L 286,138 Z" fill="#DEE4E8" stroke="#2A211C" stroke-width="2.6"/>
    <path d="M 258,224 L 292,148" fill="none" stroke="#A9B6BE" stroke-width="2.6"/>
    <path d="M 242,220 L 272,236" fill="none" stroke="#2A211C" stroke-width="11" stroke-linecap="round"/>
    <path d="M 242,220 L 272,236" fill="none" stroke="#D9B44A" stroke-width="6" stroke-linecap="round"/>
    <path d="M 238,242 L 250,234" fill="none" stroke="#2A211C" stroke-width="9" stroke-linecap="round"/>
    <path d="M 238,242 L 250,234" fill="none" stroke="#8A5A32" stroke-width="5" stroke-linecap="round"/>
'@
    emblem    = @'
    <rect x="144" y="210" width="24" height="24" rx="4" fill="{E7}" stroke="#2A211C" stroke-width="2"/>
    <path d="M 156,216 L 165,229 L 147,229 Z" fill="#2A211C"/>
'@
    fx        = @'
    <path d="M 60,264 l 3,8 l 8,3 l -8,3 l -3,8 l -3,-8 l -8,-3 l 8,-3 Z" fill="#FFF0C0" stroke="#2A211C" stroke-width="1.2"/>
'@
    shade     = ''
    ink       = ''
    map       = @{ E1 = '#C9D2D8'; E2 = '#C98A3A'; E3 = '#E4E9EC'; E4 = '#5E3A20'; E5 = '#D9B44A'; E6 = '#B7C1C8'; E7 = '#C9A227' }
}

$metalT3 = @{
    title     = 'Kim Mieu (cat_metal) — Cap 3 Tien hoa Toi thuong (chibi): Kim Cuong Chien Than, giap vang, kiem anh sang'
    backBack  = @'
    <circle cx="156" cy="226" r="98" fill="#FFE8A0" opacity="0.24"/>
    <circle cx="156" cy="126" r="86" fill="none" stroke="#FFE8A0" stroke-width="5" stroke-dasharray="12 10"/>
    <path d="M 112,206 C 88,236 80,262 86,288 C 114,278 138,286 156,296 C 174,286 198,278 226,288 C 232,262 224,236 200,206 Z" fill="#F5EFE0" stroke="#2A211C" stroke-width="3"/>
    <path d="M 92,262 L 220,262" fill="none" stroke="#E8C24A" stroke-width="5"/>
'@
    backFront = ''
    outfit    = @'
    <path d="M 126,198 C 114,214 114,250 120,268 L 190,268 C 196,250 196,214 184,198 Z" fill="{E1}" stroke="#2A211C" stroke-width="3"/>
    <path d="M 128,206 C 110,192 86,196 78,214 C 90,232 112,234 128,222 Z" fill="{E2}" stroke="#2A211C" stroke-width="3"/>
    <path d="M 184,206 C 202,192 226,196 234,214 C 222,232 200,234 184,222 Z" fill="{E2}" stroke="#2A211C" stroke-width="3"/>
    <path d="M 156,206 L 168,224 L 156,244 L 144,224 Z" fill="{E3}" stroke="#2A211C" stroke-width="2.4"/>
    <path d="M 120,262 C 130,270 142,262 156,268 C 170,262 180,270 190,262 L 190,268 L 120,268 Z" fill="{E3}" stroke="#2A211C" stroke-width="2"/>
    <rect x="116" y="246" width="78" height="12" rx="4" fill="{E4}" stroke="#2A211C" stroke-width="2.5"/>
    <rect x="148" y="244" width="14" height="16" rx="3" fill="{E5}" stroke="#2A211C" stroke-width="2"/>
'@
    arms      = $ArmsHold
    weapon    = @'
    <path d="M 122,86 L 134,44 L 148,76 L 156,38 L 164,76 L 178,44 L 190,86 C 170,76 142,76 122,86 Z" fill="{E4}" stroke="#2A211C" stroke-width="2.6"/>
    <circle cx="156" cy="70" r="5" fill="#FFF3C0" stroke="#2A211C" stroke-width="1.6"/>
    <circle cx="134" cy="66" r="4" fill="#FFF3C0" stroke="#2A211C" stroke-width="1.4"/>
    <circle cx="178" cy="66" r="4" fill="#FFF3C0" stroke="#2A211C" stroke-width="1.4"/>
    <path d="M 88,196 C 118,196 128,222 128,250 C 128,276 104,294 88,300 C 72,294 48,276 48,250 C 48,222 58,196 88,196 Z" fill="{E4}" stroke="#2A211C" stroke-width="3"/>
    <path d="M 88,206 C 110,206 118,228 118,250 C 118,272 100,286 88,292 C 76,286 58,272 58,250 C 58,228 66,206 88,206 Z" fill="none" stroke="#FFF3C0" stroke-width="4"/>
    <path d="M 88,230 L 102,250 L 74,250 Z" fill="#2A211C"/>
    <path d="M 244,214 L 264,232 L 300,146 L 284,132 Z" fill="#FFF3C0" stroke="#2A211C" stroke-width="2.6"/>
    <path d="M 252,222 L 292,142" fill="none" stroke="#E8C24A" stroke-width="3"/>
    <path d="M 238,218 L 270,236" fill="none" stroke="#2A211C" stroke-width="12" stroke-linecap="round"/>
    <path d="M 238,218 L 270,236" fill="none" stroke="{E6}" stroke-width="7" stroke-linecap="round"/>
    <path d="M 234,242 L 248,232" fill="none" stroke="#2A211C" stroke-width="9" stroke-linecap="round"/>
    <path d="M 234,242 L 248,232" fill="none" stroke="#C98A3A" stroke-width="5" stroke-linecap="round"/>
'@
    emblem    = @'
    <rect x="141" y="208" width="30" height="30" rx="5" fill="{E4}" stroke="#2A211C" stroke-width="2"/>
    <rect x="145" y="212" width="22" height="22" rx="3" fill="#FFF3C0" stroke="#2A211C" stroke-width="1.8"/>
    <path d="M 156,216 L 166,223 L 156,230 L 146,223 Z" fill="#2A211C"/>
'@
    fx        = @'
    <path d="M 70,158 l 4,10 l 10,4 l -10,4 l -4,10 l -4,-10 l -10,-4 l 10,-4 Z" fill="#FFF6D8" stroke="#2A211C" stroke-width="1.2"/>
    <path d="M 240,120 l 4,9 l 9,4 l -9,4 l -4,9 l -4,-9 l -9,-4 l 9,-4 Z" fill="#FFF6D8" stroke="#2A211C" stroke-width="1.2"/>
    <circle cx="250" cy="176" r="4" fill="#FFE8A0" stroke="#2A211C" stroke-width="1.6"/>
'@
    shade     = ''
    ink       = ''
    map       = @{ E1 = '#E8C24A'; E2 = '#F0A93A'; E3 = '#FFF3C0'; E4 = '#E8C24A'; E5 = '#FFF3C0'; E6 = '#C98A3A' }
}

$metal = @{
    id = 'metal'; fur = '#A9B4BC'; furDark = '#8A97A0'; cream = '#F0E9D8'; innerEar = '#C99A9A'; iris = '#D98A2E'; nose = '#C08E86'
    earsSvg = $EarsRound; fluff = ''; mark = ''; tailSvg = $metalTail; legsSvg = $null
    tiers = @($metalT1, $metalT2, $metalT3)
}

# ============================================================
# THO MIEU (cat_earth) — chien binh bua da, Munchkin chan ngan, NAM
# ============================================================
$earthTail = @'
    <path d="M 124,254 C 102,282 66,274 56,244 C 50,224 58,206 74,202" fill="none" stroke="#2A211C" stroke-width="20" stroke-linecap="round"/>
    <path d="M 124,254 C 102,282 66,274 56,244 C 50,224 58,206 74,202" fill="none" stroke="{FUR}" stroke-width="13" stroke-linecap="round"/>
'@
$earthMark = @'
    <path d="M 143,80 L 141,98" fill="none" stroke="{FURD}" stroke-width="6" stroke-linecap="round"/>
    <path d="M 169,80 L 171,98" fill="none" stroke="{FURD}" stroke-width="6" stroke-linecap="round"/>
    <path d="M 100,148 C 106,152 113,154 120,154" fill="none" stroke="{FURD}" stroke-width="5" stroke-linecap="round"/>
    <path d="M 212,148 C 206,152 199,154 192,154" fill="none" stroke="{FURD}" stroke-width="5" stroke-linecap="round"/>
'@

$earthT1 = @{
    title     = 'Tho Mieu (cat_earth) — Cap 1 Tan thu (chibi): tho mo, bua go, chan ngan'
    backBack  = ''
    backFront = ''
    outfit    = @'
    <path d="M 124,198 C 112,216 112,254 116,272 L 194,272 C 200,254 200,216 188,198 Z" fill="{E1}" stroke="#2A211C" stroke-width="3"/>
    <path d="M 130,204 C 142,214 170,214 182,204 C 178,222 144,222 130,204 Z" fill="{E2}"/>
    <rect x="114" y="246" width="82" height="12" rx="4" fill="{E3}" stroke="#2A211C" stroke-width="2.5"/>
    <circle cx="156" cy="252" r="6" fill="{E4}" stroke="#2A211C" stroke-width="2"/>
'@
    arms      = $ArmsHold
    weapon    = @'
    <path d="M 246,268 L 262,196" fill="none" stroke="#2A211C" stroke-width="11" stroke-linecap="round"/>
    <path d="M 246,268 L 262,196" fill="none" stroke="{E5}" stroke-width="6" stroke-linecap="round"/>
    <rect x="238" y="168" width="52" height="24" rx="8" transform="rotate(-18 264 180)" fill="{E6}" stroke="#2A211C" stroke-width="3"/>
    <path d="M 250,176 L 258,186 M 266,170 L 274,180" fill="none" stroke="{E7}" stroke-width="4"/>
'@
    emblem    = @'
    <rect x="146" y="214" width="20" height="20" rx="3" fill="{E8}" stroke="#2A211C" stroke-width="2"/>
    <rect x="151" y="219" width="10" height="10" fill="#2A211C"/>
'@
    fx        = ''
    shade     = ''
    ink       = ''
    map       = @{ E1 = '#B08A5A'; E2 = '#8A6A44'; E3 = '#C4A46A'; E4 = '#8A6A44'; E5 = '#A9743A'; E6 = '#B07A3A'; E7 = '#8A5A32'; E8 = '#7B5233' }
}

$earthT2 = @{
    title     = 'Tho Mieu (cat_earth) — Cap 2 Trung cap (chibi): giap da, bua da chien'
    backBack  = @'
    <path d="M 118,208 C 98,236 94,260 98,276 L 214,276 C 218,258 214,230 194,206 Z" fill="#7E5A38" stroke="#2A211C" stroke-width="3"/>
'@
    backFront = ''
    outfit    = @'
    <path d="M 124,198 C 112,216 112,254 116,272 L 194,272 C 200,254 200,216 188,198 Z" fill="{E1}" stroke="#2A211C" stroke-width="3"/>
    <path d="M 126,208 C 108,194 84,198 76,216 C 88,234 110,236 128,222 Z" fill="{E2}" stroke="#2A211C" stroke-width="3"/>
    <path d="M 186,208 C 204,194 228,198 236,216 C 224,234 202,236 184,222 Z" fill="{E2}" stroke="#2A211C" stroke-width="3"/>
    <path d="M 122,248 L 192,248 L 194,266 L 120,266 Z" fill="{E3}" stroke="#2A211C" stroke-width="2.4"/>
    <rect x="114" y="242" width="82" height="12" rx="4" fill="{E4}" stroke="#2A211C" stroke-width="2.5"/>
    <circle cx="156" cy="248" r="6" fill="{E5}" stroke="#2A211C" stroke-width="2"/>
'@
    arms      = $ArmsHold
    weapon    = @'
    <path d="M 244,270 L 262,192" fill="none" stroke="#2A211C" stroke-width="12" stroke-linecap="round"/>
    <path d="M 244,270 L 262,192" fill="none" stroke="{E6}" stroke-width="7" stroke-linecap="round"/>
    <rect x="232" y="158" width="62" height="28" rx="9" transform="rotate(-18 263 172)" fill="{E7}" stroke="#2A211C" stroke-width="3"/>
    <path d="M 246,168 L 256,182 M 266,160 L 276,174" fill="none" stroke="{E8}" stroke-width="4.5"/>
    <path d="M 240,170 C 246,162 254,160 260,162" fill="none" stroke="#DAD5C8" stroke-width="3"/>
'@
    emblem    = @'
    <rect x="144" y="212" width="24" height="24" rx="4" fill="{E9}" stroke="#2A211C" stroke-width="2"/>
    <rect x="150" y="218" width="12" height="12" fill="#2A211C"/>
'@
    fx        = @'
    <circle cx="80" cy="288" r="7" fill="#B9B4A8" stroke="#2A211C" stroke-width="1.8"/>
    <circle cx="228" cy="292" r="5" fill="#B9B4A8" stroke="#2A211C" stroke-width="1.8"/>
'@
    shade     = ''
    ink       = ''
    map       = @{ E1 = '#9A7448'; E2 = '#A9A49A'; E3 = '#B9B4A8'; E4 = '#5E3E24'; E5 = '#C4A46A'; E6 = '#8A6A44'; E7 = '#A9A49A'; E8 = '#7E5A38'; E9 = '#7B5233' }
}

$earthT3 = @{
    title     = 'Tho Mieu (cat_earth) — Cap 3 Tien hoa Toi thuong (chibi): Thai Son Than, bua rune, set dan'
    backBack  = @'
    <circle cx="156" cy="226" r="98" fill="#E8D27A" opacity="0.20"/>
    <path d="M 104,206 L 58,252 L 68,292 L 122,270 Z" fill="#8A8578" stroke="#2A211C" stroke-width="3"/>
    <path d="M 208,206 L 254,252 L 244,292 L 190,270 Z" fill="#8A8578" stroke="#2A211C" stroke-width="3"/>
'@
    backFront = @'
    <path d="M 40,206 L 60,196 L 70,212 L 50,224 Z" fill="#B9B4A8" stroke="#2A211C" stroke-width="2.4"/>
    <path d="M 252,196 L 276,190 L 284,208 L 260,216 Z" fill="#B9B4A8" stroke="#2A211C" stroke-width="2.4"/>
'@
    outfit    = @'
    <path d="M 124,198 C 112,216 112,254 116,272 L 194,272 C 200,254 200,216 188,198 Z" fill="{E1}" stroke="#2A211C" stroke-width="3"/>
    <path d="M 122,204 L 190,204 L 194,252 L 118,252 Z" fill="{E2}" stroke="#2A211C" stroke-width="2.6"/>
    <path d="M 140,214 L 148,226 L 140,238" fill="none" stroke="{E3}" stroke-width="3.4"/>
    <path d="M 172,214 L 164,226 L 172,238" fill="none" stroke="{E3}" stroke-width="3.4"/>
    <path d="M 96,198 L 88,168 L 108,190 Z" fill="{E4}" stroke="#2A211C" stroke-width="2.4"/>
    <path d="M 76,212 L 56,192 L 86,200 Z" fill="{E4}" stroke="#2A211C" stroke-width="2.4"/>
    <path d="M 216,198 L 224,168 L 204,190 Z" fill="{E4}" stroke="#2A211C" stroke-width="2.4"/>
    <path d="M 236,212 L 256,192 L 226,200 Z" fill="{E4}" stroke="#2A211C" stroke-width="2.4"/>
    <path d="M 126,208 C 108,194 82,198 74,216 C 88,234 110,236 128,222 Z" fill="{E4}" stroke="#2A211C" stroke-width="3"/>
    <path d="M 186,208 C 204,194 230,198 238,216 C 224,234 202,236 184,222 Z" fill="{E4}" stroke="#2A211C" stroke-width="3"/>
    <rect x="114" y="244" width="82" height="12" rx="4" fill="#5E3E24" stroke="#2A211C" stroke-width="2.5"/>
    <rect x="146" y="242" width="18" height="16" rx="3" fill="#E8D27A" stroke="#2A211C" stroke-width="2"/>
'@
    arms      = $ArmsHold
    weapon    = @'
    <path d="M 244,272 L 262,190" fill="none" stroke="#2A211C" stroke-width="14" stroke-linecap="round"/>
    <path d="M 244,272 L 262,190" fill="none" stroke="{E5}" stroke-width="8" stroke-linecap="round"/>
    <rect x="216" y="140" width="92" height="38" rx="11" transform="rotate(-18 262 159)" fill="{E6}" stroke="#2A211C" stroke-width="3.2"/>
    <path d="M 234,152 L 246,178 M 282,140 L 294,166" fill="none" stroke="#6E6A5E" stroke-width="5"/>
    <path d="M 250,148 L 262,162 L 250,176" fill="none" stroke="{E3}" stroke-width="4.5"/>
    <path d="M 272,146 L 280,160 L 272,174" fill="none" stroke="{E3}" stroke-width="4"/>
    <path d="M 210,138 L 226,150 L 218,158 L 234,172" fill="none" stroke="#2A211C" stroke-width="9" stroke-linecap="round"/>
    <path d="M 210,138 L 226,150 L 218,158 L 234,172" fill="none" stroke="{E3}" stroke-width="4.5" stroke-linecap="round"/>
    <path d="M 310,122 L 296,140 L 306,150 L 290,166" fill="none" stroke="#2A211C" stroke-width="9" stroke-linecap="round"/>
    <path d="M 310,122 L 296,140 L 306,150 L 290,166" fill="none" stroke="{E3}" stroke-width="4.5" stroke-linecap="round"/>
'@
    emblem    = @'
    <rect x="140" y="208" width="30" height="30" rx="5" fill="{E7}" stroke="#2A211C" stroke-width="2"/>
    <rect x="145" y="213" width="20" height="20" rx="3" fill="#E8D27A" stroke="#2A211C" stroke-width="1.8"/>
    <rect x="150" y="218" width="10" height="10" fill="#2A211C"/>
'@
    fx        = @'
    <path d="M 78,282 L 96,272 L 104,288 L 84,296 Z" fill="#B9B4A8" stroke="#2A211C" stroke-width="2.2"/>
    <path d="M 214,286 L 232,278 L 238,294 L 220,300 Z" fill="#B9B4A8" stroke="#2A211C" stroke-width="2.2"/>
    <path d="M 60,158 l 4,10 l 10,4 l -10,4 l -4,10 l -4,-10 l -10,-4 l 10,-4 Z" fill="#FFF3B8" stroke="#2A211C" stroke-width="1.2"/>
    <path d="M 238,116 l 3,8 l 8,3 l -8,3 l -3,8 l -3,-8 l -8,-3 l 8,-3 Z" fill="#FFF3B8" stroke="#2A211C" stroke-width="1.2"/>
'@
    shade     = ''
    ink       = ''
    map       = @{ E1 = '#A8A396'; E2 = '#B9B4A8'; E3 = '#FFE680'; E4 = '#9A958A'; E5 = '#7E5A38'; E6 = '#A8A396'; E7 = '#C9A227' }
}

$earth = @{
    id = 'earth'; fur = '#A77F52'; furDark = '#7E5A34'; cream = '#EBD8B4'; innerEar = '#C99A8A'; iris = '#C79A3A'; nose = '#B08070'
    earsSvg = $EarsPointy; fluff = ''; mark = $earthMark; tailSvg = $earthTail; legsSvg = $LegsShort
    tiers = @($earthT1, $earthT2, $earthT3)
}

# ---------- sinh 15 file SVG ----------
$cats = @($fire, $water, $wood, $metal, $earth)
$count = 0
foreach ($c in $cats) {
    for ($i = 0; $i -lt 3; $i++) {
        $t = $c.tiers[$i]
        $svg = Build-Svg -Cat $c -Tier $t
        $path = Join-Path $outDir ("cat_{0}_form{1}.svg" -f $c.id, $i)
        $enc = New-Object System.Text.UTF8Encoding($false)
        [System.IO.File]::WriteAllText($path, $svg, $enc)
        $count++
    }
}
Write-Output ("Generated $count SVG files -> $outDir")
















