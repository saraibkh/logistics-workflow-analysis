-- Logistics Reporting & Workflow Analysis SQL Queries

-- 1. Total workflows by status
SELECT status, COUNT(*) AS total_workflows
FROM logistics_workflows
GROUP BY status;

-- 2. SLA compliance rate
SELECT 
    ROUND(
        SUM(CASE WHEN within_sla = 'Yes' THEN 1 ELSE 0 END) * 100.0 /
        SUM(CASE WHEN within_sla IN ('Yes', 'No') THEN 1 ELSE 0 END),
        2
    ) AS sla_compliance_rate
FROM logistics_workflows;

-- 3. Average days to close by category
SELECT category, AVG(actual_days_to_close) AS avg_days_to_close
FROM logistics_workflows
WHERE actual_days_to_close IS NOT NULL
GROUP BY category
ORDER BY avg_days_to_close DESC;

-- 4. Workflow volume by owner team
SELECT owner_team, COUNT(*) AS workflow_count
FROM logistics_workflows
GROUP BY owner_team
ORDER BY workflow_count DESC;

-- 5. Delayed workflows by category
SELECT category, COUNT(*) AS delayed_count
FROM logistics_workflows
WHERE status = 'Delayed' OR within_sla = 'No'
GROUP BY category
ORDER BY delayed_count DESC;
