<#
.SYNOPSIS
PowerShell runner for standalone skill repository ctr-corporate-loan-security.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal', 'Playbook')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/ctr-corporate-loan-security'
)

$ErrorActionPreference = 'Stop'
$SkillId = '115'
$SkillSlug = 'ctr-corporate-loan-security'
$RepoUrl = 'https://github.com/vbc-official/ctr-corporate-loan-security.git'

$RequiredInputs = @(
    @{ Field = 'Bên Cho Vay & Bên Vay'; Detail = 'Thông tin pháp nhân/cá nhân, xác định có phải giao dịch liên kết hoặc người có liên quan theo Luật Doanh nghiệp 2020 hay không.' },
    @{ Field = 'Số tiền vay & Mục đích vay'; Detail = 'Tổng hạn mức/số tiền vay bằng VNĐ, phương thức giải ngân chuyển khoản ngân hàng.' },
    @{ Field = 'Thời hạn vay & Lãi suất'; Detail = 'Ngày giải ngân, ngày đáo hạn, lãi suất trong hạn (<= 20%/năm), lãi suất quá hạn.' },
    @{ Field = 'Biện pháp bảo đảm (nếu có)'; Detail = 'Tài sản thế chấp/cầm cố (xe, máy móc, cổ phần, BĐS) hoặc Bên bảo lãnh cá nhân/pháp nhân.' },
    @{ Field = 'Lịch trả nợ gốc và lãi'; Detail = 'Trả lãi định kỳ hàng tháng/quý hay trả một lần khi đáo hạn; điều kiện trả nợ trước hạn.' }
)
$Checklist = @(
    'Hợp đồng vay vốn doanh nghiệp tuân thủ trần lãi suất BLDS 2015.',
    'Điều khoản giải ngân chuyển khoản, lịch trả gốc/lãi và xử lý nợ quá hạn.',
    'Điều khoản Biện pháp bảo đảm (hoặc Hợp đồng bảo đảm đính kèm) và hướng dẫn đăng ký.',
    'Lưu ý phê duyệt giao dịch liên quan (Luật DN 2020) và khấu trừ thuế 5% TNCN (nếu vay cá nhân).'
)

$WorkflowSteps = @(
    @{ Step = 'Kiểm tra điều kiện hợp pháp và Thẩm quyền phê duyệt nội bộ'; Actions = @('Kiểm tra xem giao dịch vay/cho vay có thuộc trường hợp giao dịch với người có liên quan phải được HĐQT/HĐTV/ĐHĐCĐ chấp thuận theo Điều 167 hoặc Điều 67 Luật Doanh nghiệp 2020.', 'Xác nhận hình thức giải ngân và trả nợ bắt buộc bằng chuyển khoản ngân hàng (không dùng tiền mặt theo TT 09/2015/TT-BTC).') },
    @{ Step = 'Thiết lập điều khoản Số tiền vay, Lãi suất và Trần BLDS 2015'; Actions = @('Ghi rõ lãi suất trong hạn không vượt quá 20%/năm theo Điều 468 BLDS 2015.', 'Quy định lãi suất đối với nợ gốc quá hạn tối đa bằng 150% lãi suất vay trong hạn và lãi chậm trả trên tiền lãi chưa trả tối đa 10%/năm.') },
    @{ Step = 'Quy định Biện pháp bảo đảm và Đăng ký giao dịch bảo đảm'; Actions = @('Mô tả chi tiết tài sản bảo đảm (số khung/số máy, giấy chứng nhận, số lượng cổ phần) hoặc nghĩa vụ bảo lãnh liên đới của bên thứ ba.', 'Nêu rõ nghĩa vụ công chứng và đăng ký biện pháp bảo đảm tại Trung tâm đăng ký giao dịch, tài sản (Cục Đăng ký quốc gia) hoặc Văn phòng đăng ký đất đai đối với tài sản bắt buộc đăng ký.') },
    @{ Step = 'Xây dựng điều khoản Sự kiện vi phạm (Events of Default) và Thu hồi nợ sớm'; Actions = @('Liệt kê các sự kiện cho phép Bên Cho Vay tuyên bố đáo hạn trước hạn: chậm trả lãi quá 15 ngày, dùng vốn sai mục đích, tài sản bảo đảm bị kê biên/giảm giá trị, Bên Vay mất khả năng thanh toán.', 'Quy định quyền xử lý tài sản bảo đảm (bán đấu giá, nhận chính tài sản hoặc yêu cầu bên bảo lãnh thực hiện nghĩa vụ thay).') },
    @{ Step = 'Lưu ý nghĩa vụ Thuế và Hóa đơn đối với tiền lãi vay'; Actions = @('Nếu Bên Cho Vay là doanh nghiệp (không phải TCTD): Phải xuất hóa đơn GTGT (đối tượng không chịu thuế GTGT) cho khoản lãi thu được và ghi nhận thu nhập tài chính.', 'Nếu Bên Cho Vay là cá nhân: Doanh nghiệp đi vay phải khấu trừ 5% thuế TNCN từ đầu tư vốn trước khi trả lãi cho cá nhân.') }
)
$Rules = @(
    'Trần lãi suất BLDS 2015 (Điều 468): Lãi suất trong hạn <= 20%/năm; Lãi suất nợ gốc quá hạn <= 150% lãi suất trong hạn; Lãi trên lãi chậm trả <= 10%/năm.',
    'Công thức tính lãi ngày chuẩn: Tiền lãi = Số dư nợ gốc thực tế x (Lãi suất %/năm / 365) x Số ngày vay thực tế.',
    'Giao dịch liên kết (NĐ 132/2020/NĐ-CP): Tổng chi phí lãi vay được trừ khi tính thuế TNDN không vượt quá 30% tổng lợi nhuận thuần + chi phí lãi vay + khấu hao (EBITDA).'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Soạn thảo Hợp đồng vay vốn doanh nghiệp và biện pháp bảo đảm'
            Category = 'Hợp đồng B2B & Hành chính Nghị định 30/2020'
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
    'Playbook' {
        Write-Output "Playbook for $SkillSlug ($SkillId)"
        for ($i = 0; $i -lt $WorkflowSteps.Count; $i++) {
            Write-Output ("{0}. {1}" -f ($i + 1), $WorkflowSteps[$i].Step)
            foreach ($act in $WorkflowSteps[$i].Actions) { Write-Output "   - $act" }
        }
        Write-Output "Rules:"
        foreach ($r in $Rules) { Write-Output "  * $r" }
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
