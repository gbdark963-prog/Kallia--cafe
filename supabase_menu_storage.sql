-- KALLI RESTAURANT & Cafe: Fast Public Menu Image Storage Bucket
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('kallia-menu', 'kallia-menu', true, 5242880, array['image/jpeg', 'image/png', 'image/webp'])
on conflict (id) do update set
  public = true,
  file_size_limit = 5242880,
  allowed_mime_types = array['image/jpeg', 'image/png', 'image/webp'];

drop policy if exists "kallia_menu_public_read" on storage.objects;
create policy "kallia_menu_public_read" on storage.objects
for select using (bucket_id = 'kallia-menu');

drop policy if exists "kallia_menu_anon_upload" on storage.objects;
create policy "kallia_menu_anon_upload" on storage.objects
for insert with check (bucket_id = 'kallia-menu');

drop policy if exists "kallia_menu_anon_update" on storage.objects;
create policy "kallia_menu_anon_update" on storage.objects
for update using (bucket_id = 'kallia-menu');
