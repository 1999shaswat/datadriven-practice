with healthy_tasks as (
  select
    task_name,
    logical_date
  from pipeline_runs
  where run_state in ('success', 'skipped')
  group by task_name, logical_date
),
lagged as (
  select
    task_name,
    logical_date,
    lag(logical_date) over (partition by task_name order by logical_date) as prev_healthy
  from healthy_tasks
),
ans as (
  select
    task_name,
    logical_date
  from lagged
  where logical_date - prev_healthy > Interval '1 day'
)
select * from ans
