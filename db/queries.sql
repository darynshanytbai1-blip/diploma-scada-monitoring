-- 1. Прецедент: Расталмаған дабылдарды көру
SELECT a.id, e.name AS equipment, t.name AS parameter, m.value, t.unit, a.severity, m.measured_at
FROM alarms a
JOIN measurements m ON m.id = a.measurement_id
JOIN parameters t ON t.id = m.parameter_id
JOIN equipment e ON e.id = t.equipment_id
WHERE a.acknowledged_at IS NULL;

-- 2. Прецедент: Датчик трендін көру
SELECT value, measured_at FROM measurements WHERE parameter_id = 1 ORDER BY measured_at;

-- 3. Прецедент: Цехтар бойынша дабыл есебін алу
SELECT w.name, COUNT(a.id) AS alarm_count
FROM workshops w
JOIN equipment e ON e.workshop_id = w.id
JOIN parameters t ON t.equipment_id = e.id
JOIN measurements m ON m.parameter_id = t.id
JOIN alarms a ON a.measurement_id = m.id
GROUP BY w.id, w.name
ORDER BY alarm_count DESC;

-- 4. Прецедент: Командалар тарихын көру
SELECT c.created_at, u.full_name, e.name AS equipment, p.name AS parameter, c.setpoint, c.status
FROM commands c
JOIN users u ON u.id = c.user_id
JOIN parameters p ON p.id = c.parameter_id
JOIN equipment e ON e.id = p.equipment_id
ORDER BY c.created_at DESC;

-- 5. Прецедент: Пайдаланушылардың белсенділігін тексеру
SELECT u.full_name, COUNT(l.id) AS actions
FROM users u LEFT JOIN audit_log l ON l.user_id = u.id
GROUP BY u.id, u.full_name
ORDER BY actions DESC;
