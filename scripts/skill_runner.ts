import fs from "node:fs";
import path from "node:path";

export interface SkillInputSpec {
  field: string;
  detail: string;
}

export interface WorkflowStepSpec {
  stepTitle: string;
  actions: string[];
}

export interface SkillSpecification {
  id: string;
  slug: string;
  title: string;
  description: string;
  category: string;
  language: string;
  inputsRequired: SkillInputSpec[];
  workflowSteps: WorkflowStepSpec[];
  rules: string[];
  pitfalls: string[];
  checklist: string[];
}

export interface ValidationSummary {
  slug: string;
  ready: boolean;
  readinessPercent: number;
  presentFields: string[];
  missingFields: string[];
}

export const SKILL_SPEC: SkillSpecification = {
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
};

export function createInputTemplate(): Record<string, string> {
  const template: Record<string, string> = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    template[item.field] = "";
  }
  return template;
}

export function validateSkillInput(payload: Record<string, unknown>): ValidationSummary {
  const presentFields: string[] = [];
  const missingFields: string[] = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const raw = payload[item.field];
    const hasValue = raw !== undefined && raw !== null && String(raw).trim().length > 0;
    if (hasValue) presentFields.push(item.field);
    else missingFields.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const readinessPercent = total > 0 ? Math.round((presentFields.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missingFields.length === 0, readinessPercent, presentFields, missingFields };
}

function runCli(): void {
  const args = process.argv.slice(2);
  if (args.includes("--checklist")) {
    console.log(SKILL_SPEC.checklist.map((item, idx) => `${idx + 1}. [ ] ${item}`).join("\n"));
    return;
  }
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const outPath = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(outPath, JSON.stringify(createInputTemplate(), null, 2) + "\n", "utf8");
    console.log("Wrote template:", outPath);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const parsed = JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")) as Record<string, unknown>;
    const result = validateSkillInput(parsed);
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    inputs: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (process.argv[1] && process.argv[1].endsWith("skill_runner.ts")) {
  runCli();
}
