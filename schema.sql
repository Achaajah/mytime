-- MY TIME · Ruang Tumbuh Rie
-- Tempel seluruh isi file ini di Supabase > SQL Editor > Run

create table tasks (
  id uuid primary key default gen_random_uuid(),
  category text not null,
  name text not null,
  due date not null,
  status text not null default 'Belum Mulai',
  progress int not null default 0 check (progress between 0 and 100),
  note text not null default '',
  created_at timestamptz not null default now()
);

create table agenda (
  id uuid primary key default gen_random_uuid(),
  kind text not null default 'Jadwal Kuliah / Ujian',
  title text not null,
  day date not null,
  time text not null default '',
  place text not null default '',
  priority text not null default 'Sedang',
  done boolean not null default false
);

create table habits (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  sort int not null default 0
);

create table habit_logs (
  habit_id uuid not null references habits(id) on delete cascade,
  day date not null,
  primary key (habit_id, day)
);

-- Izin akses API (wajib di project Supabase baru, kalau tidak penyimpanan akan gagal)
grant usage on schema public to anon, authenticated;
grant select on all tables in schema public to anon;
grant select, insert, update, delete on all tables in schema public to authenticated;

-- Keamanan: semua orang boleh MELIHAT, hanya yang login (Rie) boleh MENGUBAH
alter table tasks enable row level security;
alter table agenda enable row level security;
alter table habits enable row level security;
alter table habit_logs enable row level security;

create policy "lihat" on tasks for select to anon, authenticated using (true);
create policy "lihat" on agenda for select to anon, authenticated using (true);
create policy "lihat" on habits for select to anon, authenticated using (true);
create policy "lihat" on habit_logs for select to anon, authenticated using (true);

create policy "ubah" on tasks for all to authenticated using (true) with check (true);
create policy "ubah" on agenda for all to authenticated using (true) with check (true);
create policy "ubah" on habits for all to authenticated using (true) with check (true);
create policy "ubah" on habit_logs for all to authenticated using (true) with check (true);

-- Tidak ada data awal: tugas, agenda, dan habit diisi sendiri oleh Rie lewat website.
