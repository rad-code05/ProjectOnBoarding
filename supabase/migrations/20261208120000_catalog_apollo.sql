-- Apollo (Raju, 2026-12-08): the staff import (F24) needs an Apollo column,
-- with Apollo's own permission profiles as the roles. Data, not code —
-- retired with active = false, never deleted; later changes in Admin →
-- Applications.
insert into public.catalog_apps (category_id, name, actions, permissions, sort_order)
select c.id, 'Apollo', '{Grant,Modify,Remove}'::text[],
       '{Admin,Non-admin,"Account Executive (AE)"}'::text[], 75
from public.catalog_categories c
where c.name = 'Business, finance & operations'
on conflict (name) do nothing;
