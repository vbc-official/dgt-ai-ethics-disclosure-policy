#!/usr/bin/env python3
"""Python runner and input validator for dgt-ai-ethics-disclosure-policy."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "100",
  "slug": "dgt-ai-ethics-disclosure-policy",
  "title": "Xây dựng Quy chế gắn nhãn nội dung AI và quản trị sử dụng AI doanh nghiệp",
  "description": "Soạn thảo Quy chế quản trị sử dụng Trí tuệ nhân tạo (AI Governance Policy) trong doanh nghiệp, quy tắc gắn nhãn minh bạch nội dung do AI tạo sinh (hình ảnh, video, chatbot, bài viết) và kiểm soát rủi ro rò rỉ dữ liệu, bản quyền.",
  "category": "TMĐT, Nền tảng số & Bảo vệ Dữ liệu Cá nhân",
  "language": "vi",
  "nd30Compliant": true,
  "inputsRequired": [
    {
      "field": "Danh mục công cụ AI sử dụng",
      "detail": "Các công cụ AI nội bộ (self-hosted/API doanh nghiệp) và công cụ AI công cộng nhân viên đang dùng."
    },
    {
      "field": "Phạm vi ứng dụng AI",
      "detail": "Marketing/Content, Chăm sóc khách hàng (Chatbot), Lập trình, Nhân sự (sàng lọc CV) hay Đánh giá tín dụng."
    },
    {
      "field": "Phân loại dữ liệu doanh nghiệp",
      "detail": "Mức độ mật của dữ liệu (Công khai, Nội bộ, Bảo mật, Dữ liệu cá nhân nhạy cảm)."
    },
    {
      "field": "Kênh phát hành nội dung AI",
      "detail": "Website, mạng xã hội, quảng cáo, sản phẩm phần mềm hay tài liệu gửi khách hàng."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Phân loại rủi ro ứng dụng AI và kiểm kê công cụ",
      "actions": [
        "Lập danh sách các công cụ AI được phê duyệt (Approved AI Tools có cam kết không dùng dữ liệu đầu vào để train model) và danh sách công cụ bị cấm/hạn chế.",
        "Đánh giá mức độ rủi ro: Rủi ro thấp (hỗ trợ soạn thảo) vs. Rủi ro cao (tuyển dụng, chấm điểm tín dụng, y tế, ra quyết định tự động ảnh hưởng quyền lợi người dân)."
      ]
    },
    {
      "stepTitle": "Thiết lập quy tắc bảo mật dữ liệu đầu vào (Prompt Security)",
      "actions": [
        "Cấm tuyệt đối nhập dữ liệu cá nhân (PII), thông tin tài chính, hợp đồng mật và mã nguồn độc quyền vào tài khoản AI miễn phí/công cộng.",
        "Yêu cầu ẩn danh hóa (anonymize) mọi số liệu mẫu trước khi đưa vào công cụ AI phân tích."
      ]
    },
    {
      "stepTitle": "Ban hành quy tắc gắn nhãn minh bạch nội dung AI (AI Disclosure)",
      "actions": [
        "Gắn nhãn rõ ràng cho hình ảnh, âm thanh, video do AI tạo ra hoặc chỉnh sửa giống người thật (Deepfake/Synthetic media) để tránh gây nhầm lẫn.",
        "Thông báo ngay từ câu chào đầu tiên khi khách hàng tương tác với Chatbot/Tổng đài viên AI (Tôi là trợ lý ảo AI của...)."
      ]
    },
    {
      "stepTitle": "Thiết lập nguyên tắc Con người kiểm duyệt (Human-in-the-Loop)",
      "actions": [
        "Bắt buộc nhân sự kiểm tra tính chính xác, loại bỏ thông tin sai lệch (hallucination), định kiến và rà soát bản quyền trước khi xuất bản nội dung do AI tạo.",
        "Không để AI tự động ra quyết định từ chối tuyển dụng, từ chối giao dịch hoặc khóa tài khoản mà không có cơ chế cho con người xem xét lại."
      ]
    },
    {
      "stepTitle": "Đào tạo nhân sự và giám sát tuân thủ định kỳ",
      "actions": [
        "Yêu cầu toàn bộ nhân sự ký cam kết tuân thủ Quy chế sử dụng AI doanh nghiệp.",
        "Rà soát log sử dụng API AI, cập nhật danh mục công cụ được cấp phép và quy tắc gắn nhãn mỗi 6 tháng."
      ]
    }
  ],
  "rules": [
    "Quy tắc Đèn giao thông cho Dữ liệu & AI: Dữ liệu Mật/PII -> Đỏ (Cấm đưa lên AI công cộng); Dữ liệu Nội bộ -> Vàng (Chỉ dùng AI Enterprise không train model); Dữ liệu Công khai -> Xanh (Được phép dùng).",
    "Quy tắc 2 lớp minh bạch: Nội dung AI tổng hợp phải có nhãn hiển thị cho người dùng (Visible Label) và siêu dữ liệu nguồn gốc (Metadata/C2PA nếu hạ tầng hỗ trợ).",
    "Nguyên tắc Human-in-the-Loop: AI chỉ đóng vai trò đề xuất/soạn thảo; con người chịu trách nhiệm pháp lý cuối cùng đối với mọi đầu ra."
  ],
  "pitfalls": [
    "Nhân viên copy toàn bộ danh sách khách hàng (tên, SĐT, email) hoặc hợp đồng mật lên ChatGPT bản miễn phí để tóm tắt, gây lộ lọt dữ liệu.",
    "Dùng AI tạo ảnh/video người nổi tiếng hoặc nhân vật giả lập để chạy quảng cáo mà không gắn nhãn, gây hiểu lầm và vi phạm quyền hình ảnh.",
    "Triển khai AI tự động lọc hồ sơ ứng viên hoặc chấm điểm khách hàng nhưng không thông báo và không có cơ chế khiếu nại."
  ],
  "checklist": [
    "Văn bản Quy chế quản trị và sử dụng AI trong doanh nghiệp (Corporate AI Usage Policy).",
    "Bảng phân loại dữ liệu Đỏ - Vàng - Xanh khi làm việc với công cụ AI.",
    "Hướng dẫn chuẩn gắn nhãn nội dung AI (Chatbot, Hình ảnh, Video, Văn bản) trên các kênh truyền thông.",
    "Phiếu đánh giá rủi ro hệ thống AI (AI Impact Assessment) và Bản cam kết tuân thủ của nhân viên."
  ]
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
