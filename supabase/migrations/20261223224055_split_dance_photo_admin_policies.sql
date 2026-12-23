drop policy if exists "Admins manage dance photos" on public.dance_library_photos;
drop policy if exists "Admins insert dance photos" on public.dance_library_photos;
drop policy if exists "Admins update dance photos" on public.dance_library_photos;
drop policy if exists "Admins delete dance photos" on public.dance_library_photos;

create policy "Admins insert dance photos"
on public.dance_library_photos
for insert to authenticated
with check ((select public.is_tari_admin()));

create policy "Admins update dance photos"
on public.dance_library_photos
for update to authenticated
using ((select public.is_tari_admin()))
with check ((select public.is_tari_admin()));

create policy "Admins delete dance photos"
on public.dance_library_photos
for delete to authenticated
using ((select public.is_tari_admin()));
