-- BioTest PostgreSQL / Supabase schema v1
create table if not exists question_banks (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  exam text,
  year int,
  variant int,
  status text not null default 'draft',
  created_at timestamptz not null default now()
);
create table if not exists questions (
  id text primary key,
  bank_id uuid references question_banks(id) on delete cascade,
  part text not null check (part in ('A','B')),
  number int not null,
  question_type text not null check (question_type in ('single_choice','multiple_choice','sequence','matching','numeric','text')),
  prompt text not null,
  details text,
  topic text,
  subtopic text,
  correct_answer jsonb not null,
  explanation text,
  explanation_status text,
  source_page int,
  mobile_suitable boolean not null default false,
  review_status text not null default 'needs_review',
  unique(bank_id,part,number)
);
create table if not exists question_options (
  id bigint generated always as identity primary key,
  question_id text not null references questions(id) on delete cascade,
  option_key text not null,
  option_text text not null,
  sort_order int not null,
  unique(question_id,option_key)
);
create table if not exists question_assets (
  id uuid primary key default gen_random_uuid(),
  question_id text not null references questions(id) on delete cascade,
  storage_path text not null,
  alt_text text,
  asset_type text not null default 'image'
);
create index if not exists questions_topic_idx on questions(topic,subtopic);
create index if not exists questions_bank_order_idx on questions(bank_id,part,number);
