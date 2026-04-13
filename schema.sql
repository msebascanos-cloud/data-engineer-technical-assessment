CREATE TABLE jobs (
	job_title TEXT, 
	job_title_short TEXT, 
	company_id FLOAT, 
	location_id BIGINT, 
	job_schedule_type TEXT, 
	job_work_from_home BOOLEAN, 
	job_posted_date TEXT, 
	job_no_degree_mention BOOLEAN, 
	job_health_insurance BOOLEAN, 
	job_id BIGINT
);

CREATE TABLE companies (
	company_name TEXT, 
	company_id BIGINT
);

CREATE TABLE locations (
	job_location TEXT, 
	job_country TEXT, 
	location_id BIGINT
);

CREATE TABLE skills (
	skill_name TEXT, 
	skill_id BIGINT
);

CREATE TABLE job_skills (
	job_id BIGINT, 
	skill_id BIGINT
);

