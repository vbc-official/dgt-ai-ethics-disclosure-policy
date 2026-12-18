#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="100"
SKILL_SLUG="dgt-ai-ethics-disclosure-policy"
REPO_URL="https://github.com/vbc-official/dgt-ai-ethics-disclosure-policy.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Danh mục công cụ AI sử dụng" "Các công cụ AI nội bộ (self-hosted/API doanh nghiệp) và công cụ AI công cộng nhân viên đang dùng."
  printf '  - %s: %s\n' "Phạm vi ứng dụng AI" "Marketing/Content, Chăm sóc khách hàng (Chatbot), Lập trình, Nhân sự (sàng lọc CV) hay Đánh giá tín dụng."
  printf '  - %s: %s\n' "Phân loại dữ liệu doanh nghiệp" "Mức độ mật của dữ liệu (Công khai, Nội bộ, Bảo mật, Dữ liệu cá nhân nhạy cảm)."
  printf '  - %s: %s\n' "Kênh phát hành nội dung AI" "Website, mạng xã hội, quảng cáo, sản phẩm phần mềm hay tài liệu gửi khách hàng."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Văn bản Quy chế quản trị và sử dụng AI trong doanh nghiệp (Corporate AI Usage Policy)."
  printf '%s\n' "2. [ ] Bảng phân loại dữ liệu Đỏ - Vàng - Xanh khi làm việc với công cụ AI."
  printf '%s\n' "3. [ ] Hướng dẫn chuẩn gắn nhãn nội dung AI (Chatbot, Hình ảnh, Video, Văn bản) trên các kênh truyền thông."
  printf '%s\n' "4. [ ] Phiếu đánh giá rủi ro hệ thống AI (AI Impact Assessment) và Bản cam kết tuân thủ của nhân viên."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
