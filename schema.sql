-- Compoundify database setup. Paste all of this into Supabase > SQL Editor and press Run.
create table if not exists public.settings (
  user_id uuid primary key references auth.users(id) on delete cascade,
  data jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);
create table if not exists public.months (
  user_id uuid not null references auth.users(id) on delete cascade,
  month text not null check (month ~ '^\d{4}-\d{2}$'),
  data jsonb not null default '{}'::jsonb,
  primary key (user_id, month)
);
alter table public.settings enable row level security;
alter table public.months enable row level security;

drop policy if exists "own settings" on public.settings;
create policy "own settings" on public.settings for all to authenticated
  using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
drop policy if exists "own months" on public.months;
create policy "own months" on public.months for all to authenticated
  using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);

grant select, insert, update, delete on public.settings, public.months to authenticated;
revoke all on public.settings, public.months from anon;

-- Lets signed-in people delete their own account (and, through "on delete cascade", all their numbers).
create or replace function public.delete_my_account() returns void
  language sql security definer set search_path = ''
  as $$ delete from auth.users where id = auth.uid(); $$;
revoke all on function public.delete_my_account() from public, anon;
grant execute on function public.delete_my_account() to authenticated;
