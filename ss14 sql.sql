SELECT
    customer_id,
    SUM(amount) AS tong_so_tien_thanh_toan
FROM
    payment
GROUP BY
    customer_id
ORDER BY
    tong_so_tien_thanh_toan DESC; -- Sắp xếp để xem khách hàng chi tiêu nhiều nhất
SELECT
    payment_id,
    customer_id,
    amount AS so_tien_giao_dich,
    payment_date,
    SUM(amount) OVER (PARTITION BY customer_id) AS tong_tien_khach_hang
FROM
    payment
ORDER BY
    customer_id, payment_date;
    
SELECT
    payment_id,
    customer_id,
    amount,
    AVG(amount) OVER (PARTITION BY customer_id) AS doanh_thu_trung_binh_khach_hang,
    CASE
        WHEN amount > AVG(amount) OVER (PARTITION BY customer_id) THEN N'Trên trung bình'
        ELSE N'Dưới trung bình hoặc bằng' -- Bao gồm cả trường hợp bằng và dưới trung bình
    END AS phan_loai_giao_dich
FROM
    payment
ORDER BY
    customer_id, payment_date DESC;
    
SELECT
    title,
    rating,
    length,
    ROW_NUMBER() OVER (
        PARTITION BY rating
        ORDER BY length DESC
    ) AS thu_hang_do_dai
FROM
    film
ORDER BY
    rating, thu_hang_do_dai;
    
SELECT
    rental_id,
    customer_id,
    rental_date AS ngay_thue_hien_tai,
    LAG(rental_date, 1, NULL) OVER (
        PARTITION BY customer_id
        ORDER BY rental_date
    ) AS ngay_thue_truoc_do,
    DATEDIFF(
        rental_date,
        LAG(rental_date, 1, NULL) OVER (
            PARTITION BY customer_id
            ORDER BY rental_date
        )
    ) AS so_ngay_chenh_lech
FROM
    rental
ORDER BY
    customer_id, ngay_thue_hien_tai;
    
SELECT
    payment_id,
    DATE(payment_date) AS ngay_giao_dich,
    amount,
    DENSE_RANK() OVER (
        PARTITION BY DATE(payment_date)
        ORDER BY amount DESC
    ) AS hang_giao_dich_trong_ngay
FROM
    payment
ORDER BY
    ngay_giao_dich, hang_giao_dich_trong_ngay;