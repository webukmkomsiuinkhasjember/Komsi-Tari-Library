alter table public.dance_library
  add column if not exists published_at timestamptz;

-- Preserve a reasonable publication date for existing published archives.
update public.dance_library
set published_at = coalesce(created_at, now())
where is_published = true
  and published_at is null;
