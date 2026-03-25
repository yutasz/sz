-- sz - URL Shortener Schema
-- Supabase の SQL Editor に貼り付けて実行してください

-- リンクテーブル
create table if not exists links (
  id          uuid        default gen_random_uuid() primary key,
  short_code  text        unique not null,
  long_url    text        not null,
  title       text,
  created_at  timestamptz default now()
);

-- クリックテーブル
create table if not exists clicks (
  id          bigserial   primary key,
  link_id     uuid        references links(id) on delete cascade,
  clicked_at  timestamptz default now(),
  referrer    text,
  user_agent  text
);

-- インデックス
create index if not exists clicks_link_id_idx on clicks(link_id);
create index if not exists clicks_clicked_at_idx on clicks(clicked_at);

-- RLS を有効化
alter table links  enable row level security;
alter table clicks enable row level security;

-- ポリシー: リンク
create policy "Public: read links"
  on links for select using (true);

create policy "Auth: insert links"
  on links for insert with check (auth.role() = 'authenticated');

create policy "Auth: update links"
  on links for update using (auth.role() = 'authenticated');

create policy "Auth: delete links"
  on links for delete using (auth.role() = 'authenticated');

-- ポリシー: クリック
create policy "Public: insert clicks"
  on clicks for insert with check (true);

create policy "Auth: read clicks"
  on clicks for select using (auth.role() = 'authenticated');
