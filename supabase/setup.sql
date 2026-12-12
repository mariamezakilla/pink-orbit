create table if not exists public.planner_data (
    user_id uuid primary key references auth.users (id) on delete cascade,
    state jsonb not null default '{}'::jsonb,
    updated_at timestamptz not null default now()
);

alter table public.planner_data enable row level security;

revoke all on table public.planner_data from public, anon;
grant select, insert, update on table public.planner_data to authenticated;

drop policy if exists "Users can access their own planner data" on public.planner_data;
create policy "Users can access their own planner data"
    on public.planner_data
    for all
    to authenticated
    using ((select auth.uid()) = user_id)
    with check ((select auth.uid()) = user_id);

do $$
begin
    if not exists (
        select 1
        from pg_publication_tables
        where pubname = 'supabase_realtime'
          and schemaname = 'public'
          and tablename = 'planner_data'
    ) then
        execute 'alter publication supabase_realtime add table public.planner_data';
    end if;
end
$$;
