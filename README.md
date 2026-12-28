# HanIPA — Ứng Dụng iOS Học Tiếng Hàn IPA & Giao Tiếp Hàng Ngày

Ứng dụng iOS Native viết bằng **SwiftUI** (iOS 17+), thiết kế trực quan dành riêng cho người Việt học phát âm **IPA tiếng Hàn**, ghi nhớ từ vựng theo ngữ cảnh, tự ghép câu chuẩn ngữ pháp S-O-V và luyện thuộc mẫu câu giao tiếp hàng ngày.

## Tính năng chính

1. **Học IPA & Ghép Âm Trực Quan (`IPALabView`)**
   - Bảng 40 âm tiếng Hàn (Phụ âm cơ bản, Phụ âm căng, Nguyên âm cơ bản, Nguyên âm ghép) kèm **ký hiệu IPA**, **khẩu hình miệng** và **mẹo phát âm cho người Việt**.
   - **Ghép Âm Trực Quan (Syllable Mixer)**: Chọn Phụ âm đầu + Nguyên âm + Batchim để tạo chữ Hangul và nghe phát âm chuẩn / chậm (`0.6x`).
   - **Tra IPA Nhanh (`QuickIPATranslatorSheet`)**: Nhập bất kỳ từ/câu tiếng Hàn nào để xem phiên âm IPA tự động (hỗ trợ liên âm, mũi hóa, trung hòa batchim) và nghe đọc.

2. **Từ Vựng Theo Chủ Đề & Flashcard (`VocabularyView`)**
   - 6 chủ đề thiết thực: Chào hỏi, Ăn uống, Mua sắm, Di chuyển, Học & Làm, Sinh hoạt.
   - Mỗi từ có **IPA**, **Mẹo nhớ (Memory Hook)** và **Câu ví dụ thực tế**.
   - Chế độ **Ôn Flashcard** lật thẻ, đánh dấu "Đã thuộc" / "Cần ôn lại" và lưu tiến độ tự động.

3. **Tạo Câu Tiếng Hàn Thông Minh (`SentenceBuilderView`)**
   - **Ghép câu S-O-V trực quan** với các khối màu sắc (Chủ ngữ + Tân ngữ/Địa điểm + Động từ + Thì hiện tại/quá khứ/muốn/yêu cầu).
   - **Từ mới → Câu**: Xem các câu giao tiếp gắn liền với từng từ vựng để nhớ từ nhanh hơn.
   - **Sổ câu đã lưu**: Lưu lại các câu tự tạo để luyện tập mỗi ngày.

4. **Luyện Câu & Thuộc Câu Giao Tiếp (`ConversationPracticeView`)**
   - Các tình huống giao tiếp hàng ngày: Quán cà phê, Nhà hàng, Mua sắm, Hỏi đường, Làm quen, Cần giúp đỡ.
   - 3 chế độ luyện thuộc câu: **Nghe & Thuộc**, **Xếp từ thành câu**, và **Điền từ vào chỗ trống**.

## Cách mở và chạy trên Xcode (macOS)

1. Mở file `HanIPA.xcodeproj` bằng **Xcode 15 trở lên** trên macOS.
2. Chọn target **HanIPA** và chọn iPhone Simulator (ví dụ: iPhone 15 / iPhone 16, iOS 17.0+) hoặc kết nối iPhone thật.
3. Nhấn **Cmd + R** để build và chạy ứng dụng.
