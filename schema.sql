create table public.reports (
 id uuid primary key default gen_random_uuid(),
 user_id uuid not null references auth.users(id) on delete cascade default auth.uid(),
 subject text not null check (char_length(trim(subject)) between 1 and 60),
 title text not null check (char_length(trim(title)) between 1 and 200),
 due_date date not null,
 is_completed boolean not null default false,
 created_at timestamptz not null default now(),
 updated_at timestamptz not null default now()
);
create index reports_owner_due on public.reports(user_id,due_date);
alter table public.reports enable row level security;
revoke all on public.reports from anon;
grant select, insert, update, delete on public.reports to authenticated;
create policy own_select on public.reports for select to authenticated using ((select auth.uid())=user_id);
create policy own_insert on public.reports for insert to authenticated with check ((select auth.uid())=user_id);
create policy own_update on public.reports for update to authenticated using ((select auth.uid())=user_id) with check ((select auth.uid())=user_id);
create policy own_delete on public.reports for delete to authenticated using ((select auth.uid())=user_id);
create function public.reports_touch() returns trigger language plpgsql set search_path = '' as $$ begin new.updated_at=now(); return new; end; $$;
create trigger reports_touch before update on public.reports for each row execute function public.reports_touch();