-- BeMind: Supabase 테이블 생성 스크립트
-- Supabase 대시보드 > SQL Editor 에서 이 내용을 붙여넣고 Run 하세요.

create table public.emotion_records (
  id bigint generated always as identity primary key,
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  date date not null,
  time text not null,
  emotion text not null,
  intensity smallint not null check (intensity between 1 and 5),
  event text default '',
  detail text default '',
  body_reaction text[] not null default '{}',
  helpful_actions text[] not null default '{}',
  useful boolean,
  created_at timestamptz not null default now()
);

alter table public.emotion_records enable row level security;

create policy "select_own_records" on public.emotion_records
  for select using (auth.uid() = user_id);

create policy "insert_own_records" on public.emotion_records
  for insert with check (auth.uid() = user_id);

create policy "update_own_records" on public.emotion_records
  for update using (auth.uid() = user_id) with check (auth.uid() = user_id);

create policy "delete_own_records" on public.emotion_records
  for delete using (auth.uid() = user_id);
