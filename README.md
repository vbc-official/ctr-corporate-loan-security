# Soạn thảo Hợp đồng vay vốn doanh nghiệp và biện pháp bảo đảm

> **Nhóm chuyên môn:** Hợp đồng B2B & Hành chính Nghị định 30/2020 | **Kho độc lập:** `vbc-official/ctr-corporate-loan-security` | **Giấy phép:** MIT

Soạn thảo Hợp đồng vay vốn giữa doanh nghiệp với doanh nghiệp (không phải tổ chức tín dụng) hoặc cá nhân cho doanh nghiệp vay, tuân thủ trần lãi suất Bộ luật Dân sự 2015, quy định giao dịch không dùng tiền mặt và biện pháp bảo đảm (cầm cố, thế chấp, bảo lãnh).

---

## 1. Chức năng cốt lõi của Skill

Skill này giúp AI Agent và người dùng thực hiện trọn vẹn nghiệp vụ **Soạn thảo Hợp đồng vay vốn doanh nghiệp và biện pháp bảo đảm** theo quy trình chuẩn hóa:
1. **Kiểm tra & thu thập đủ đầu vào bắt buộc:** Tự động rà soát 5 trường dữ liệu đầu vào trước khi xử lý.
2. **Thực thi theo quy trình 5 bước chuẩn:** Dẫn dắt từng bước từ phân tích điều kiện, áp dụng căn cứ pháp lý đến hoàn thiện hồ sơ/kết quả đầu ra.
3. **Kiểm soát rủi ro & nghiệm thu:** Áp dụng các quy tắc kiểm soát bắt buộc, cảnh báo lỗi thường gặp và xuất checklist nghiệm thu 4 điểm.

## 2. Khi nào kích hoạt & Câu lệnh gọi mẫu

- Công ty mẹ cho công ty con vay vốn lưu động hoặc hai doanh nghiệp đối tác hỗ trợ tài chính ngắn hạn.
- Cổ đông/thành viên hoặc cá nhân cho doanh nghiệp vay vốn bổ sung nguồn vốn kinh doanh.
- Cần thiết lập biện pháp bảo đảm (thế chấp tài sản, cầm cố cổ phần/phần vốn góp, bảo lãnh của bên thứ ba) và xử lý thuế lãi vay.

**Ví dụ câu lệnh gọi AI Agent (Prompt mẫu):**
- *"Áp dụng skill `ctr-corporate-loan-security` để thực hiện: Soạn thảo Hợp đồng vay vốn doanh nghiệp và biện pháp bảo đảm."*
- *"Kiểm tra dữ liệu đầu vào và lập checklist nghiệm thu cho nghiệp vụ Soạn thảo Hợp đồng vay vốn doanh nghiệp và biện pháp bảo đảm."*
- *"Hướng dẫn chi tiết từng bước và cảnh báo lỗi thường gặp khi làm Soạn thảo Hợp đồng vay vốn doanh nghiệp và biện pháp bảo đảm."*

## 3. Căn cứ pháp lý & Chuẩn nghiệp vụ

- Bộ luật Dân sự 91/2015/QH13 (Điều 463-471: Hợp đồng vay tài sản; Điều 292-350: Biện pháp bảo đảm thực hiện nghĩa vụ; Điều 468: Trần lãi suất 20%/năm).
- Nghị định 222/2013/NĐ-CP & Thông tư 09/2015/TT-BTC (doanh nghiệp vay/cho vay lẫn nhau không được dùng tiền mặt, phải chuyển khoản).
- Nghị định 132/2020/NĐ-CP (lưu ý khống chế chi phí lãi vay 30% EBITDA nếu là giao dịch liên kết).

## Quy chuẩn Kỹ thuật Trình bày Văn bản & Hợp đồng Chuẩn Nhà nước (Nghị định 30/2020/NĐ-CP)

Khi soạn thảo hoặc xuất bản in văn bản hành chính, hợp đồng, hồ sơ thủ tục hành chính, bắt buộc tuân thủ **Phụ lục I Nghị định 30/2020/NĐ-CP**:

| Thành phần kỹ thuật | Quy chuẩn bắt buộc |
| :--- | :--- |
| **Khổ giấy** | Khổ **A4 (210 mm x 297 mm)**, mặc định trình bày theo chiều dài (portrait); chỉ xoay ngang (landscape) khi có bảng, biểu rộng không làm phụ lục riêng. |
| **Định lề trang** | Lề trên: **20-25 mm** - Lề dưới: **20-25 mm** - Lề trái: **30-35 mm** - Lề phải: **15-20 mm**. |
| **Phông chữ & Bảng mã** | Phông **Times New Roman**, bảng mã **Unicode (TCVN 6909:2001)**, chữ **màu đen**. |
| **Cỡ chữ nội dung chính** | Cỡ **13 hoặc 14** (kiểu chữ đứng); lùi đầu dòng đoạn 1 cm hoặc 1,27 cm; khoảng cách đoạn tối thiểu 6 pt; giãn dòng đơn đến 1,5 lines. |
| **Đánh số trang** | Đánh bằng **chữ số Ả Rập** (cỡ 13-14, kiểu chữ đứng), **canh giữa lề trên** và **ẩn số trang 1**. |
| **Thể thức đầu trang** | Quốc hiệu (12-13 pt in hoa đậm) & Tiêu ngữ (13-14 pt đậm, gạch chân liền); Tên cơ quan (12-13 pt in hoa đậm, gạch dưới dài 1/3-1/2); Số/ký hiệu (13 pt đứng); Địa danh, ngày tháng năm (13-14 pt nghiêng, ngày < 10 và tháng 1, 2 thêm số 0). |

Mẫu HTML/CSS in A4 chuẩn đã được đính kèm sẵn tại `templates/mau-van-ban-a4-nd30.html`.


## 4. Dữ liệu đầu vào cần chuẩn bị

| Trường dữ liệu | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Bên Cho Vay & Bên Vay** | Thông tin pháp nhân/cá nhân, xác định có phải giao dịch liên kết hoặc người có liên quan theo Luật Doanh nghiệp 2020 hay không. |
| **Số tiền vay & Mục đích vay** | Tổng hạn mức/số tiền vay bằng VNĐ, phương thức giải ngân chuyển khoản ngân hàng. |
| **Thời hạn vay & Lãi suất** | Ngày giải ngân, ngày đáo hạn, lãi suất trong hạn (<= 20%/năm), lãi suất quá hạn. |
| **Biện pháp bảo đảm (nếu có)** | Tài sản thế chấp/cầm cố (xe, máy móc, cổ phần, BĐS) hoặc Bên bảo lãnh cá nhân/pháp nhân. |
| **Lịch trả nợ gốc và lãi** | Trả lãi định kỳ hàng tháng/quý hay trả một lần khi đáo hạn; điều kiện trả nợ trước hạn. |

**Mẫu JSON đầu vào (`input.json`):**
```json
{
  "Bên Cho Vay & Bên Vay": "<Thông tin pháp nhân/cá nhân, xác định có phải gi>",
  "Số tiền vay & Mục đích vay": "<Tổng hạn mức/số tiền vay bằng VNĐ, phương thức g>",
  "Thời hạn vay & Lãi suất": "<Ngày giải ngân, ngày đáo hạn, lãi suất trong hạn>",
  "Biện pháp bảo đảm (nếu có)": "<Tài sản thế chấp/cầm cố (xe, máy móc, cổ phần, B>",
  "Lịch trả nợ gốc và lãi": "<Trả lãi định kỳ hàng tháng/quý hay trả một lần k>"
}
```

## 5. Quy trình thực hiện chi tiết từng bước

### Bước 1: Kiểm tra điều kiện hợp pháp và Thẩm quyền phê duyệt nội bộ
  - Kiểm tra xem giao dịch vay/cho vay có thuộc trường hợp giao dịch với người có liên quan phải được HĐQT/HĐTV/ĐHĐCĐ chấp thuận theo Điều 167 hoặc Điều 67 Luật Doanh nghiệp 2020.
  - Xác nhận hình thức giải ngân và trả nợ bắt buộc bằng chuyển khoản ngân hàng (không dùng tiền mặt theo TT 09/2015/TT-BTC).

### Bước 2: Thiết lập điều khoản Số tiền vay, Lãi suất và Trần BLDS 2015
  - Ghi rõ lãi suất trong hạn không vượt quá 20%/năm theo Điều 468 BLDS 2015.
  - Quy định lãi suất đối với nợ gốc quá hạn tối đa bằng 150% lãi suất vay trong hạn và lãi chậm trả trên tiền lãi chưa trả tối đa 10%/năm.

### Bước 3: Quy định Biện pháp bảo đảm và Đăng ký giao dịch bảo đảm
  - Mô tả chi tiết tài sản bảo đảm (số khung/số máy, giấy chứng nhận, số lượng cổ phần) hoặc nghĩa vụ bảo lãnh liên đới của bên thứ ba.
  - Nêu rõ nghĩa vụ công chứng và đăng ký biện pháp bảo đảm tại Trung tâm đăng ký giao dịch, tài sản (Cục Đăng ký quốc gia) hoặc Văn phòng đăng ký đất đai đối với tài sản bắt buộc đăng ký.

### Bước 4: Xây dựng điều khoản Sự kiện vi phạm (Events of Default) và Thu hồi nợ sớm
  - Liệt kê các sự kiện cho phép Bên Cho Vay tuyên bố đáo hạn trước hạn: chậm trả lãi quá 15 ngày, dùng vốn sai mục đích, tài sản bảo đảm bị kê biên/giảm giá trị, Bên Vay mất khả năng thanh toán.
  - Quy định quyền xử lý tài sản bảo đảm (bán đấu giá, nhận chính tài sản hoặc yêu cầu bên bảo lãnh thực hiện nghĩa vụ thay).

### Bước 5: Lưu ý nghĩa vụ Thuế và Hóa đơn đối với tiền lãi vay
  - Nếu Bên Cho Vay là doanh nghiệp (không phải TCTD): Phải xuất hóa đơn GTGT (đối tượng không chịu thuế GTGT) cho khoản lãi thu được và ghi nhận thu nhập tài chính.
  - Nếu Bên Cho Vay là cá nhân: Doanh nghiệp đi vay phải khấu trừ 5% thuế TNCN từ đầu tư vốn trước khi trả lãi cho cá nhân.

## 6. Công thức, Định mức & Quy tắc kiểm soát

- Trần lãi suất BLDS 2015 (Điều 468): Lãi suất trong hạn <= 20%/năm; Lãi suất nợ gốc quá hạn <= 150% lãi suất trong hạn; Lãi trên lãi chậm trả <= 10%/năm.
- Công thức tính lãi ngày chuẩn: Tiền lãi = Số dư nợ gốc thực tế x (Lãi suất %/năm / 365) x Số ngày vay thực tế.
- Giao dịch liên kết (NĐ 132/2020/NĐ-CP): Tổng chi phí lãi vay được trừ khi tính thuế TNDN không vượt quá 30% tổng lợi nhuận thuần + chi phí lãi vay + khấu hao (EBITDA).

## 7. Lỗi thường gặp & Checklist nghiệm thu

### Lỗi thực tế cần tránh
- [!] Cho vay lãi suất vượt quá 20%/năm (bị vô hiệu phần vượt, thậm chí rủi ro hình sự nếu vượt 100%/năm).
- [!] Giải ngân hoặc thu hồi nợ vay giữa hai doanh nghiệp bằng tiền mặt, vi phạm NĐ 222/2013/NĐ-CP và bị loại chi phí lãi vay khi quyết toán thuế.
- [!] Thế chấp bất động sản hoặc cầm cố cổ phần/máy móc nhưng không công chứng/đăng ký giao dịch bảo đảm, khiến hợp đồng bảo đảm không có hiệu lực đối kháng với bên thứ ba.

### Checklist đầu ra bắt buộc
- [ ] Hợp đồng vay vốn doanh nghiệp tuân thủ trần lãi suất BLDS 2015.
- [ ] Điều khoản giải ngân chuyển khoản, lịch trả gốc/lãi và xử lý nợ quá hạn.
- [ ] Điều khoản Biện pháp bảo đảm (hoặc Hợp đồng bảo đảm đính kèm) và hướng dẫn đăng ký.
- [ ] Lưu ý phê duyệt giao dịch liên quan (Luật DN 2020) và khấu trừ thuế 5% TNCN (nếu vay cá nhân).

## 8. Hướng dẫn Cài đặt & Cấu trúc Kho

### Cài đặt trực tiếp vào dự án / công cụ AI
```bash
git clone https://github.com/vbc-official/ctr-corporate-loan-security.git
```

- **Antigravity Plugin:** chép thư mục này vào `%USERPROFILE%\.gemini\config\plugins\ctr-corporate-loan-security` (Windows) hoặc `~/.gemini/config/plugins/ctr-corporate-loan-security` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** chép `skills/ctr-corporate-loan-security/` vào `.agents/skills/ctr-corporate-loan-security` hoặc `.claude/skills/ctr-corporate-loan-security`.

### Cấu trúc tệp trong Repository
```text
ctr-corporate-loan-security/
├── SKILL.md                              # Hướng dẫn chuẩn cho AI Agent (YAML + 6 mục)
├── skills/ctr-corporate-loan-security/SKILL.md         # Bản tương thích Plugin/Agents
├── plugin.json                           # Metadata Antigravity Plugin
├── README.md                             # Tài liệu hướng dẫn đầy đủ
├── templates/mau-van-ban-a4-nd30.html  # Mẫu in A4 chuẩn NĐ 30/2020/NĐ-CP
└── assets/icon.svg
```

## Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
