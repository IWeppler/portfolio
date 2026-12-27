-- Suma la marca Voyya al modulo Content (su kit: lib/content/kits/voyya.ts).
-- Solo amplia los valores permitidos; no toca datos.

alter table content_posts drop constraint if exists content_posts_brand_check;
alter table content_posts
  add constraint content_posts_brand_check check (brand in ('portfolio', 'comerz', 'voyya'));

alter table content_library drop constraint if exists content_library_brand_check;
alter table content_library
  add constraint content_library_brand_check check (brand is null or brand in ('portfolio', 'comerz', 'voyya'));
