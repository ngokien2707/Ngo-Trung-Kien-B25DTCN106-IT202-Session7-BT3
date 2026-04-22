--  bạn b thắng do exist/ not exist có cơ chế dừng sớm khi tìm thấy 1 dòng thỏa mãn điều kiện làm cho chương trình phải duyệt qua ít dữ liệu hơn nên tối ưu hơn về hiệu năng 
SELECT S.EMAIL
FROM STUDENTS S
WHERE NOT EXISTS (
    SELECT 1
    FROM PAYMENTS P
    WHERE P.STUDENT_ID = S.ID
      AND P.PAYMENT_DATE >= '2024-01-01'
      AND P.PAYMENT_DATE < '2025-01-01'
);