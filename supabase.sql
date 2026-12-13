-- Run this once in Supabase: SQL Editor > New query > Run
create table chats (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users on delete cascade,
  title text,
  created_at timestamptz default now()
);
create table messages (
  id bigint generated always as identity primary key,
  chat_id uuid not null references chats on delete cascade,
  user_id uuid not null references auth.users on delete cascade,
  role text not null check (role in ('user','assistant')),
  content text not null,
  created_at timestamptz default now()
);
create table usage (
  id bigint generated always as identity primary key,
  user_id uuid not null default auth.uid() references auth.users on delete cascade,
  created_at timestamptz default now()
);
create index on messages (chat_id, id);
create index on usage (user_id, created_at);

alter table chats enable row level security;
alter table messages enable row level security;
alter table usage enable row level security;

create policy "own chats" on chats for all using (user_id = auth.uid()) with check (user_id = auth.uid());
create policy "read own messages" on messages for select using (user_id = auth.uid());
create policy "add own messages" on messages for insert with check (
  user_id = auth.uid() and exists (select 1 from chats where chats.id = chat_id and chats.user_id = auth.uid())
);
-- usage rows can be read and added, never deleted, so the daily limit can't be reset
create policy "read own usage" on usage for select using (user_id = auth.uid());
create policy "add own usage" on usage for insert with check (user_id = auth.uid());
