-- liquibase formatted sql
-- changeset HALODB:1764329684923 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\imdrf_map_fda_load.sql
-- sqlcl_snapshot src/database/halodb/tables/imdrf_map_fda_load.sql:null:a258796829196a373ad9abea416b2f9478541d26:create

create table halodb.imdrf_map_fda_load (
    imdrf_code varchar2(10 char) not null enable,
    fda_code   number,
    ncit_code  varchar2(10 char),
    entity_id  number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
)
no inmemory
    parallel;

