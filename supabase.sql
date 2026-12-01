-- Incolla tutto questo in Supabase > SQL Editor > New query, poi premi Run.

create table if not exists spese  (id uuid primary key default gen_random_uuid(), data jsonb not null, created_at timestamptz default now());
create table if not exists viaggi (id uuid primary key default gen_random_uuid(), data jsonb not null, created_at timestamptz default now());
create table if not exists config (id text primary key, data jsonb not null);

alter table spese  enable row level security;
alter table viaggi enable row level security;
alter table config enable row level security;

-- Accesso via API solo per utenti con login (niente accesso anonimo).
grant select, insert, update, delete on spese, viaggi, config to authenticated;

-- Solo chi ha fatto login (voi due) può leggere e scrivere.
create policy "coppia" on spese  for all to authenticated using (true) with check (true);
create policy "coppia" on viaggi for all to authenticated using (true) with check (true);
create policy "coppia" on config for all to authenticated using (true) with check (true);

-- Aggiornamenti in tempo reale tra i due telefoni.
alter publication supabase_realtime add table spese, viaggi, config;
