select count (*) from mental_health_clean mhc 


Does Therapy Actually Reduce Burnout?
select 
	case when uses_therapy = 1 then 'Uses Therapy'
		else 'No Therapy' end as therapy_status,
	round(avg(burnout_score)::numeric,2) as avg_burnout,
	round(avg(stress_score)::numeric,2) as avg_stress,
	round(avg(job_satisfaction_score)::numeric,2) as avg_satisfaction,
	count(*) as total
from public.mental_health_clean mhc 
group by mhc.uses_therapy;

High Risk Employees
select country, job_role, industry,
	count(*) as high_risk_count
from public.mental_health_clean 
where burnout_score >=7
and therapy_access = 0
and job_change_intention = 1
and work_hours_per_week > 50
group by country, job_role,industry
order by high_risk_count desc;

Countries by Burnout
select country,
	round(avg(burnout_Score)::numeric,2) as avg_burnout,
	round(avg(salary_usd)::numeric,0) as avg_salary,
	count(*) as Total_Employees,
	rank() over(order by avg(burnout_Score)desc) as burnout_rank
from public.mental_health_clean
group by country;

Top 3 Most Burned Out Employees Per Job role
SELECT * FROM (
    SELECT employee_id, job_role, country,
           burnout_score, stress_score,
           work_hours_per_week,
           ROW_NUMBER() OVER(PARTITION BY job_role
                             ORDER BY burnout_score DESC) AS rank
    FROM public.mental_health_clean
) ranked
WHERE rank <= 3
ORDER BY job_role,rank;

Gender Pay Gap by Seniority
select seniority_level, gender,
	round(avg(salary_usd):: numeric,0)as avg_salary,
	count(*) as total
from public.mental_health_clean
where gender in('Male','Female')
group by seniority_level, gender
order by seniority_level, gender;

