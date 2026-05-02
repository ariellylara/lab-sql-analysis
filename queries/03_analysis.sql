-- Tempo médio por unidade
SELECT 
    l.lab_name,
    AVG(e.result_date - e.order_date) AS avg_time,
    COUNT(*) AS total_exams
FROM exams e
JOIN labs l ON e.lab_id = l.id
GROUP BY l.lab_name;

-- Tempo médio por tipo de exame
SELECT 
    exam_type,
    AVG(result_date - order_date) AS avg_time,
    COUNT(*) AS total
FROM exams
GROUP BY exam_type
ORDER BY avg_time DESC;