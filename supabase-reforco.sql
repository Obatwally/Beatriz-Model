-- REFORÇO DE SEGURANÇA — rode UMA vez no Supabase → SQL Editor → Run (pode rodar de novo sem problema).
-- Não mexe no e-mail da Beatriz (a função is_owner continua como está) nem apaga nenhuma foto.

-- 1) Bucket de imagens: só JPEG, até 10 MB por arquivo (o painel sempre envia JPEG já reduzido)
update storage.buckets set file_size_limit = 10485760, allowed_mime_types = array['image/jpeg'] where id = 'portfolio';

-- 2) Visitantes só leem: remove qualquer permissão de escrita do papel anônimo
revoke insert, update, delete, truncate on public.photos, public.site from anon;

-- 3) Validações no banco (valem para novas gravações; fotos já salvas não são afetadas)
alter table public.photos drop constraint if exists photos_texto_ck;
alter table public.photos add constraint photos_texto_ck check (char_length(title) <= 80 and char_length(description) <= 300 and char_length(alt) <= 200) not valid;
alter table public.photos drop constraint if exists photos_formato_ck;
alter table public.photos add constraint photos_formato_ck check (ratio between 0.5 and 2 and pos ~ '^[0-9]{1,3}% [0-9]{1,3}%$') not valid;
alter table public.photos drop constraint if exists photos_caminho_ck;
alter table public.photos add constraint photos_caminho_ck check (path ~ '^fotos/[0-9a-f-]{36}\.jpg$' and (thumb_path is null or thumb_path ~ '^fotos/t-[0-9a-f-]{36}\.jpg$')) not valid;
alter table public.site drop constraint if exists site_insta_ck;
alter table public.site add constraint site_insta_ck check (insta ~ '^[A-Za-z0-9._]{0,30}$') not valid;

-- 4) Limite de 8 publicadas sem brecha para dois salvamentos simultâneos
create or replace function public.limite_oito() returns trigger language plpgsql as $$
begin
  if new.published then
    perform pg_advisory_xact_lock(8);
    if (select count(*) from public.photos where published and id <> new.id) >= 8 then
      raise exception 'Limite de 8 fotos publicadas';
    end if;
  end if;
  return new;
end $$;

-- 5) Consulta do site mais rápida
create index if not exists photos_pub_pos on public.photos (published, position);
