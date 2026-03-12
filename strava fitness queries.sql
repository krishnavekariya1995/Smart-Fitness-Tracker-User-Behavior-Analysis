Create database strava_analysis;

use strava_analysis;

create table fitness_data(
Id varchar(50),
Date varchar(50),
TotalSteps varchar(50),
TotalDistance varchar(50),
TrackerDistance varchar(50),
LoggedActivitiesDistance varchar(50),
VeryActiveDistance varchar(50),
ModeratelyActiveDistance varchar(50),
LightActiveDistance varchar(50),
SedentaryActiveDistance varchar(50),
VeryActiveMinutes varchar(50),
FairlyActiveMinutes varchar(50),
LightlyActiveMinutes varchar(50),
SedentaryMinutes varchar(50),
Calories varchar(50),
Weekday_x varchar(50),
ActivityLevel varchar(20),
TotalSleepRecords varchar(50),
TotalMinutesAsleep varchar(50),
TotalTimeInBed varchar(50),
SleepEfficiency varchar(50),
Weekday_y varchar(50),
BMI varchar(50),
BMICategory varchar(20));

show warnings;
select * from fitness_data;

rename table fitness_data_raw to fitness_data ;

Set sql_safe_updates = 0;

update fitness_data set
TotalSteps = nullif(TotalSteps, ''),
TotalDistance = nullif(TotalDistance, ''),
TrackerDistance = nullif(TrackerDistance, ''),
LoggedActivitiesDistance = nullif(LoggedActivitiesDistance, ''),
VeryActiveDistance = nullif(VeryActiveDistance, ''),
ModeratelyActiveDistance = nullif(ModeratelyActiveDistance, ''),
LightActiveDistance = nullif(LightActiveDistance, ''),
SedentaryActiveDistance = nullif(SedentaryActiveDistance, ''),
VeryActiveMinutes = nullif(VeryActiveMinutes, ''),
FairlyActiveMinutes = nullif(FairlyActiveMinutes, ''),
LightlyActiveMinutes = nullif(LightlyActiveMinutes, ''),
SedentaryMinutes = nullif(SedentaryMinutes, ''),
Calories = nullif(Calories, ''),
TotalSleepRecords = nullif(TotalSleepRecords, ''),
TotalMinutesAsleep = nullif(TotalMinutesAsleep, ''),
TotalTimeInBed = nullif(TotalTimeInBed, ''),
SleepEfficiency = nullif(SleepEfficiency, ''),
BMI = nullif(BMI, '');

alter table fitness_data modify Date Date;

alter table fitness_data
modify Id bigint,
modify TotalSteps Int,
modify TotalDistance Decimal(10,2),
modify TrackerDistance Decimal(10,2),
modify LoggedActivitiesDistance Decimal(10,2),
modify VeryActiveDistance Decimal(10,2),
modify ModeratelyActiveDistance Decimal(10,2),
modify LightActiveDistance Decimal(10,2),
modify SedentaryActiveDistance Decimal(10,2),
modify VeryActiveMinutes int,
modify FairlyActiveMinutes int,
modify LightlyActiveMinutes int,
modify SedentaryMinutes int,
modify Calories int,
modify TotalSleepRecords int,
modify TotalMinutesAsleep int,
modify TotalTimeInBed int,
modify SleepEfficiency Decimal(10,2),
Modify BMI Decimal(10,2);

describe fitness_data;


select id, Date, count(*) from fitness_data group by id, Date having count(*) >1;

alter table fitness_data add primary key (Id, Date)

select count(*) from fitness_data where Date is null;

show index from fitness_data;
----------------------------------------------------------------------------------------------
select avg(TotalSteps) as Avg_steps from fitness_data;

select min(TotalSteps), max(TotalSteps), stddev(TotalSteps) from fitness_data;

select avg(Calories) as Avg_Calories from fitness_data;

select avg(TotalMinutesAsleep)/60 As AVg_Sleep_hours from fitness_data;

select avg(SedentaryMinutes), max(SedentaryMinutes) from fitness_data;

select ActivityLevel, count(*) as count from fitness_data group by ActivityLevel;

select BMICategory, count(*) as count from fitness_data group by BMICategory;

select (avg(TotalSteps * Calories) - avg(TotalSteps)*Avg(Calories))/(stddev(TotalSteps)*Stddev(Calories))as steps_calories_correlation from fitness_data;

select ActivityLevel, avg(TotalMinutesAsleep) as Avg_sleep from fitness_data group by ActivityLevel;

select BMICategory, avg(TotalSteps) as avg_steps from fitness_data where BMICategory is not null group by BMICategory;

Select Weekday_x as weekday, avg(TotalSteps) as avg_steps from fitness_data group by Weekday_x;

select Weekday_y as weekday, avg(TotalMinutesAsleep) as avg_sleep from fitness_data group by Weekday_y;

select case when SedentaryMinutes < 600 then 'low' when SedentaryMinutes between 600 and 900 then 'medium' else 'high' end as SedentaryGroup, avg(TotalMinutesAsleep) from fitness_data group by SedentaryGroup;

select (avg(TotalSteps * TotalMinutesAsleep) - avg(TotalSteps)*avg(TotalMinutesAsleep))/(stddev(TotalSteps)*stddev(TotalMinutesAsleep))as steps_sleep_correlation from fitness_data;

select Weekday_x, ActivityLevel, avg(TotalSteps) as avg_steps from fitness_data group by Weekday_x, ActivityLevel;

select BMICategory, ActivityLevel, count(*) as count from fitness_data where BMICategory is not null group by BMICategory, ActivityLevel;

select ActivityLevel, avg(TotalSteps) as avg_steps, avg(Calories) as Avg_Calories, avg(TotalMinutesAsleep) as avg_sleep, avg(SedentaryMinutes) as avg_sedentary from fitness_data group by ActivityLevel;

select BMICategory, avg(TotalSteps) as Avg_steps, avg(Calories) as Avg_calories, avg(SedentaryMinutes) as Avg_sedentary from fitness_data where BMI is not null group by BMICategory;

select Weekday_y, ActivityLevel, avg(TotalMinutesAsleep) from fitness_data group by Weekday_y, ActivityLevel;

select avg(TotalSteps) as avg_Steps, avg(Calories) as Avg_calories, avg(TotalMinutesAsleep) as avg_Sleep, avg(SedentaryMinutes) as avg_Sedentary from fitness_data;