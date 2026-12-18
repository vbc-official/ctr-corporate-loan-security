#!/usr/bin/env python3
"""Python runner and input validator for ctr-corporate-loan-security."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "115",
  "slug": "ctr-corporate-loan-security",
  "title": "Soạn thảo Hợp đồng vay vốn doanh nghiệp và biện pháp bảo đảm",
  "description": "Soạn thảo Hợp đồng vay vốn giữa doanh nghiệp với doanh nghiệp (không phải tổ chức tín dụng) hoặc cá nhân cho doanh nghiệp vay, tuân thủ trần lãi suất Bộ luật Dân sự 2015, quy định giao dịch không dùng tiền mặt và biện pháp bảo đảm (cầm cố, thế chấp, bảo lãnh).",
  "category": "Hợp đồng B2B & Hành chính Nghị định 30/2020",
  "language": "vi",
  "nd30Compliant": true,
  "inputsRequired": [
    {
      "field": "Bên Cho Vay & Bên Vay",
      "detail": "Thông tin pháp nhân/cá nhân, xác định có phải giao dịch liên kết hoặc người có liên quan theo Luật Doanh nghiệp 2020 hay không."
    },
    {
      "field": "Số tiền vay & Mục đích vay",
      "detail": "Tổng hạn mức/số tiền vay bằng VNĐ, phương thức giải ngân chuyển khoản ngân hàng."
    },
    {
      "field": "Thời hạn vay & Lãi suất",
      "detail": "Ngày giải ngân, ngày đáo hạn, lãi suất trong hạn (<= 20%/năm), lãi suất quá hạn."
    },
    {
      "field": "Biện pháp bảo đảm (nếu có)",
      "detail": "Tài sản thế chấp/cầm cố (xe, máy móc, cổ phần, BĐS) hoặc Bên bảo lãnh cá nhân/pháp nhân."
    },
    {
      "field": "Lịch trả nợ gốc và lãi",
      "detail": "Trả lãi định kỳ hàng tháng/quý hay trả một lần khi đáo hạn; điều kiện trả nợ trước hạn."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Kiểm tra điều kiện hợp pháp và Thẩm quyền phê duyệt nội bộ",
      "actions": [
        "Kiểm tra xem giao dịch vay/cho vay có thuộc trường hợp giao dịch với người có liên quan phải được HĐQT/HĐTV/ĐHĐCĐ chấp thuận theo Điều 167 hoặc Điều 67 Luật Doanh nghiệp 2020.",
        "Xác nhận hình thức giải ngân và trả nợ bắt buộc bằng chuyển khoản ngân hàng (không dùng tiền mặt theo TT 09/2015/TT-BTC)."
      ]
    },
    {
      "stepTitle": "Thiết lập điều khoản Số tiền vay, Lãi suất và Trần BLDS 2015",
      "actions": [
        "Ghi rõ lãi suất trong hạn không vượt quá 20%/năm theo Điều 468 BLDS 2015.",
        "Quy định lãi suất đối với nợ gốc quá hạn tối đa bằng 150% lãi suất vay trong hạn và lãi chậm trả trên tiền lãi chưa trả tối đa 10%/năm."
      ]
    },
    {
      "stepTitle": "Quy định Biện pháp bảo đảm và Đăng ký giao dịch bảo đảm",
      "actions": [
        "Mô tả chi tiết tài sản bảo đảm (số khung/số máy, giấy chứng nhận, số lượng cổ phần) hoặc nghĩa vụ bảo lãnh liên đới của bên thứ ba.",
        "Nêu rõ nghĩa vụ công chứng và đăng ký biện pháp bảo đảm tại Trung tâm đăng ký giao dịch, tài sản (Cục Đăng ký quốc gia) hoặc Văn phòng đăng ký đất đai đối với tài sản bắt buộc đăng ký."
      ]
    },
    {
      "stepTitle": "Xây dựng điều khoản Sự kiện vi phạm (Events of Default) và Thu hồi nợ sớm",
      "actions": [
        "Liệt kê các sự kiện cho phép Bên Cho Vay tuyên bố đáo hạn trước hạn: chậm trả lãi quá 15 ngày, dùng vốn sai mục đích, tài sản bảo đảm bị kê biên/giảm giá trị, Bên Vay mất khả năng thanh toán.",
        "Quy định quyền xử lý tài sản bảo đảm (bán đấu giá, nhận chính tài sản hoặc yêu cầu bên bảo lãnh thực hiện nghĩa vụ thay)."
      ]
    },
    {
      "stepTitle": "Lưu ý nghĩa vụ Thuế và Hóa đơn đối với tiền lãi vay",
      "actions": [
        "Nếu Bên Cho Vay là doanh nghiệp (không phải TCTD): Phải xuất hóa đơn GTGT (đối tượng không chịu thuế GTGT) cho khoản lãi thu được và ghi nhận thu nhập tài chính.",
        "Nếu Bên Cho Vay là cá nhân: Doanh nghiệp đi vay phải khấu trừ 5% thuế TNCN từ đầu tư vốn trước khi trả lãi cho cá nhân."
      ]
    }
  ],
  "rules": [
    "Trần lãi suất BLDS 2015 (Điều 468): Lãi suất trong hạn <= 20%/năm; Lãi suất nợ gốc quá hạn <= 150% lãi suất trong hạn; Lãi trên lãi chậm trả <= 10%/năm.",
    "Công thức tính lãi ngày chuẩn: Tiền lãi = Số dư nợ gốc thực tế x (Lãi suất %/năm / 365) x Số ngày vay thực tế.",
    "Giao dịch liên kết (NĐ 132/2020/NĐ-CP): Tổng chi phí lãi vay được trừ khi tính thuế TNDN không vượt quá 30% tổng lợi nhuận thuần + chi phí lãi vay + khấu hao (EBITDA)."
  ],
  "pitfalls": [
    "Cho vay lãi suất vượt quá 20%/năm (bị vô hiệu phần vượt, thậm chí rủi ro hình sự nếu vượt 100%/năm).",
    "Giải ngân hoặc thu hồi nợ vay giữa hai doanh nghiệp bằng tiền mặt, vi phạm NĐ 222/2013/NĐ-CP và bị loại chi phí lãi vay khi quyết toán thuế.",
    "Thế chấp bất động sản hoặc cầm cố cổ phần/máy móc nhưng không công chứng/đăng ký giao dịch bảo đảm, khiến hợp đồng bảo đảm không có hiệu lực đối kháng với bên thứ ba."
  ],
  "checklist": [
    "Hợp đồng vay vốn doanh nghiệp tuân thủ trần lãi suất BLDS 2015.",
    "Điều khoản giải ngân chuyển khoản, lịch trả gốc/lãi và xử lý nợ quá hạn.",
    "Điều khoản Biện pháp bảo đảm (hoặc Hợp đồng bảo đảm đính kèm) và hướng dẫn đăng ký.",
    "Lưu ý phê duyệt giao dịch liên quan (Luật DN 2020) và khấu trừ thuế 5% TNCN (nếu vay cá nhân)."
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
