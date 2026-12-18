<#
.SYNOPSIS
PowerShell runner for standalone skill repository dgt-ai-ethics-disclosure-policy.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal', 'Playbook')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/dgt-ai-ethics-disclosure-policy'
)

$ErrorActionPreference = 'Stop'
$SkillId = '100'
$SkillSlug = 'dgt-ai-ethics-disclosure-policy'
$RepoUrl = 'https://github.com/vbc-official/dgt-ai-ethics-disclosure-policy.git'

$RequiredInputs = @(
    @{ Field = 'Danh mục công cụ AI sử dụng'; Detail = 'Các công cụ AI nội bộ (self-hosted/API doanh nghiệp) và công cụ AI công cộng nhân viên đang dùng.' },
    @{ Field = 'Phạm vi ứng dụng AI'; Detail = 'Marketing/Content, Chăm sóc khách hàng (Chatbot), Lập trình, Nhân sự (sàng lọc CV) hay Đánh giá tín dụng.' },
    @{ Field = 'Phân loại dữ liệu doanh nghiệp'; Detail = 'Mức độ mật của dữ liệu (Công khai, Nội bộ, Bảo mật, Dữ liệu cá nhân nhạy cảm).' },
    @{ Field = 'Kênh phát hành nội dung AI'; Detail = 'Website, mạng xã hội, quảng cáo, sản phẩm phần mềm hay tài liệu gửi khách hàng.' }
)
$Checklist = @(
    'Văn bản Quy chế quản trị và sử dụng AI trong doanh nghiệp (Corporate AI Usage Policy).',
    'Bảng phân loại dữ liệu Đỏ - Vàng - Xanh khi làm việc với công cụ AI.',
    'Hướng dẫn chuẩn gắn nhãn nội dung AI (Chatbot, Hình ảnh, Video, Văn bản) trên các kênh truyền thông.',
    'Phiếu đánh giá rủi ro hệ thống AI (AI Impact Assessment) và Bản cam kết tuân thủ của nhân viên.'
)

$WorkflowSteps = @(
    @{ Step = 'Phân loại rủi ro ứng dụng AI và kiểm kê công cụ'; Actions = @('Lập danh sách các công cụ AI được phê duyệt (Approved AI Tools có cam kết không dùng dữ liệu đầu vào để train model) và danh sách công cụ bị cấm/hạn chế.', 'Đánh giá mức độ rủi ro: Rủi ro thấp (hỗ trợ soạn thảo) vs. Rủi ro cao (tuyển dụng, chấm điểm tín dụng, y tế, ra quyết định tự động ảnh hưởng quyền lợi người dân).') },
    @{ Step = 'Thiết lập quy tắc bảo mật dữ liệu đầu vào (Prompt Security)'; Actions = @('Cấm tuyệt đối nhập dữ liệu cá nhân (PII), thông tin tài chính, hợp đồng mật và mã nguồn độc quyền vào tài khoản AI miễn phí/công cộng.', 'Yêu cầu ẩn danh hóa (anonymize) mọi số liệu mẫu trước khi đưa vào công cụ AI phân tích.') },
    @{ Step = 'Ban hành quy tắc gắn nhãn minh bạch nội dung AI (AI Disclosure)'; Actions = @('Gắn nhãn rõ ràng cho hình ảnh, âm thanh, video do AI tạo ra hoặc chỉnh sửa giống người thật (Deepfake/Synthetic media) để tránh gây nhầm lẫn.', 'Thông báo ngay từ câu chào đầu tiên khi khách hàng tương tác với Chatbot/Tổng đài viên AI (Tôi là trợ lý ảo AI của...).') },
    @{ Step = 'Thiết lập nguyên tắc Con người kiểm duyệt (Human-in-the-Loop)'; Actions = @('Bắt buộc nhân sự kiểm tra tính chính xác, loại bỏ thông tin sai lệch (hallucination), định kiến và rà soát bản quyền trước khi xuất bản nội dung do AI tạo.', 'Không để AI tự động ra quyết định từ chối tuyển dụng, từ chối giao dịch hoặc khóa tài khoản mà không có cơ chế cho con người xem xét lại.') },
    @{ Step = 'Đào tạo nhân sự và giám sát tuân thủ định kỳ'; Actions = @('Yêu cầu toàn bộ nhân sự ký cam kết tuân thủ Quy chế sử dụng AI doanh nghiệp.', 'Rà soát log sử dụng API AI, cập nhật danh mục công cụ được cấp phép và quy tắc gắn nhãn mỗi 6 tháng.') }
)
$Rules = @(
    'Quy tắc Đèn giao thông cho Dữ liệu & AI: Dữ liệu Mật/PII -> Đỏ (Cấm đưa lên AI công cộng); Dữ liệu Nội bộ -> Vàng (Chỉ dùng AI Enterprise không train model); Dữ liệu Công khai -> Xanh (Được phép dùng).',
    'Quy tắc 2 lớp minh bạch: Nội dung AI tổng hợp phải có nhãn hiển thị cho người dùng (Visible Label) và siêu dữ liệu nguồn gốc (Metadata/C2PA nếu hạ tầng hỗ trợ).',
    'Nguyên tắc Human-in-the-Loop: AI chỉ đóng vai trò đề xuất/soạn thảo; con người chịu trách nhiệm pháp lý cuối cùng đối với mọi đầu ra.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Xây dựng Quy chế gắn nhãn nội dung AI và quản trị sử dụng AI doanh nghiệp'
            Category = 'TMĐT, Nền tảng số & Bảo vệ Dữ liệu Cá nhân'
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
