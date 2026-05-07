SELECT * FROM Courses
WHERE id NOT IN (SELECT course_id FROM Enrollments WHERE course_id IS NOT NULL );

/* 
  GIẢI THÍCH BẰNG LOGIC TOÁN HỌC (BOOLEAN LOGIC):

  1. PHÂN RÃ BIỂU THỨC:
     Vế "id NOT IN (1, 2, NULL)" tương đương với:
     NOT (id = 1 OR id = 2 OR id = NULL)

  2. TÁC ĐỘNG CỦA NULL:
     Trong SQL, "id = NULL" luôn trả về UNKNOWN (không phải TRUE cũng không phải FALSE).
     Vậy biểu thức trở thành: NOT (id = 1 OR id = 2 OR UNKNOWN)

  3. KẾT QUẢ CUỐI CÙNG:
     - Nếu "id" là 1 hoặc 2: Vế trong ngoặc là TRUE -> NOT TRUE = FALSE.
     - Nếu "id" là giá trị khác (ví dụ 3): Vế trong ngoặc là (FALSE OR FALSE OR UNKNOWN) = UNKNOWN.
     - Kết quả của "NOT UNKNOWN" vẫn là UNKNOWN.

  => VÌ "WHERE" CHỈ LẤY KẾT QUẢ TRUE, MÀ BIỂU THỨC TRÊN CHỈ TRẢ VỀ FALSE HOẶC UNKNOWN,
     NÊN TOÀN BỘ TRUY VẤN SỤP ĐỔ (TRẢ VỀ RỖNG).
*/

    
