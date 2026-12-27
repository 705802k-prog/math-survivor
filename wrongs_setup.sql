-- 수학 서바이버: 틀린 문제 저장하는 표 만들기
-- Supabase SQL Editor 에 전부 붙여 넣고 Run 을 누르세요. 여러 번 실행해도 괜찮아요.
do $setup$
begin
  create table if not exists public.quizmaze_wrongs (
    id         bigint generated always as identity primary key,
    room_code  text not null references public.quizmaze_rooms(code) on delete cascade,
    player_id  text not null check (char_length(player_id) between 8 and 40),
    nickname   text not null check (char_length(nickname) between 1 and 8),
    unit       text not null check (char_length(unit) <= 30),
    question   text not null check (char_length(question) <= 400),
    picked     text not null check (char_length(picked) <= 100),
    answer     text not null check (char_length(answer) <= 100),
    created_at timestamptz not null default now()
  );
  create index if not exists quizmaze_wrongs_room_idx on public.quizmaze_wrongs (room_code);
  alter table public.quizmaze_wrongs enable row level security;
  grant select, insert on public.quizmaze_wrongs to anon;
  drop policy if exists "quizmaze wrongs insert" on public.quizmaze_wrongs;
  drop policy if exists "quizmaze wrongs select" on public.quizmaze_wrongs;
  create policy "quizmaze wrongs insert" on public.quizmaze_wrongs for insert to anon
    with check (exists (select 1 from public.quizmaze_rooms r where r.code = room_code));
  create policy "quizmaze wrongs select" on public.quizmaze_wrongs for select to anon using (true);
end
$setup$;
