-- 다예 해빗트래커(개인 습관) 저장 공간
-- Supabase > SQL Editor 에 붙여넣고 Run 을 눌러 한 번만 실행하세요. (다예 사이트 DB)

create table if not exists daily_habits (
  id text primary key,
  name text not null,
  color text,
  sort_order integer default 0,
  created_at timestamptz default now()
);

create table if not exists daily_habit_records (
  id text primary key,
  daily_habit_id text not null references daily_habits(id) on delete cascade,
  date date not null,
  done boolean default true
);

alter table daily_habits enable row level security;
alter table daily_habit_records enable row level security;

create policy "daily_habits all" on daily_habits for all using (true) with check (true);
create policy "daily_habit_records all" on daily_habit_records for all using (true) with check (true);
