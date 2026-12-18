#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="115"
SKILL_SLUG="ctr-corporate-loan-security"
REPO_URL="https://github.com/vbc-official/ctr-corporate-loan-security.git"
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
  printf '  - %s: %s\n' "Bên Cho Vay & Bên Vay" "Thông tin pháp nhân/cá nhân, xác định có phải giao dịch liên kết hoặc người có liên quan theo Luật Doanh nghiệp 2020 hay không."
  printf '  - %s: %s\n' "Số tiền vay & Mục đích vay" "Tổng hạn mức/số tiền vay bằng VNĐ, phương thức giải ngân chuyển khoản ngân hàng."
  printf '  - %s: %s\n' "Thời hạn vay & Lãi suất" "Ngày giải ngân, ngày đáo hạn, lãi suất trong hạn (<= 20%/năm), lãi suất quá hạn."
  printf '  - %s: %s\n' "Biện pháp bảo đảm (nếu có)" "Tài sản thế chấp/cầm cố (xe, máy móc, cổ phần, BĐS) hoặc Bên bảo lãnh cá nhân/pháp nhân."
  printf '  - %s: %s\n' "Lịch trả nợ gốc và lãi" "Trả lãi định kỳ hàng tháng/quý hay trả một lần khi đáo hạn; điều kiện trả nợ trước hạn."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Hợp đồng vay vốn doanh nghiệp tuân thủ trần lãi suất BLDS 2015."
  printf '%s\n' "2. [ ] Điều khoản giải ngân chuyển khoản, lịch trả gốc/lãi và xử lý nợ quá hạn."
  printf '%s\n' "3. [ ] Điều khoản Biện pháp bảo đảm (hoặc Hợp đồng bảo đảm đính kèm) và hướng dẫn đăng ký."
  printf '%s\n' "4. [ ] Lưu ý phê duyệt giao dịch liên quan (Luật DN 2020) và khấu trừ thuế 5% TNCN (nếu vay cá nhân)."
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
