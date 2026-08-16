-- BeMind: "기록이 도움이 되었나요?" 예/아니오 평가 기능 추가
-- Supabase 대시보드 > SQL Editor 에서 이 내용을 붙여넣고 Run 하세요.
-- (이미 emotion_records 테이블이 있는 프로젝트에 적용하는 마이그레이션입니다)

alter table public.emotion_records
  add column if not exists useful boolean;

-- 저장 직후 평가를 기록하려면 사용자가 본인 레코드를 수정(update)할 수 있어야 하는데,
-- 기존 정책에는 update가 없어서 새로 추가합니다.
create policy "update_own_records" on public.emotion_records
  for update using (auth.uid() = user_id) with check (auth.uid() = user_id);
