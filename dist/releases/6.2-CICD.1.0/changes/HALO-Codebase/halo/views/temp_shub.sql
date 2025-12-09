-- liquibase formatted sql
-- changeset HALO:1764329022590 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\temp_shub.sql
-- sqlcl_snapshot src/database/halo/views/temp_shub.sql:null:13da58a0641de8813ad8b524bbb517a062227e21:create

create or replace force editionable view halo.temp_shub (
    json
) as
    select
            json_object(
                'PT' value pt
            returning clob)
        json
    from
        temp_abhi;

