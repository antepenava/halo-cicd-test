-- liquibase formatted sql
-- changeset HALODB:1764329728650 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_c_strength_load.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_c_strength_load.sql:null:c649bfb7c9530f52924162570e665936e574d978:create

create table halodb.whodd_c_strength_load (
    strength_id        varchar2(10 char),
    strength_text      varchar2(500 char),
    language_code      varchar2(5 char),
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    last_modified_date timestamp(6) default current_timestamp not null enable,
    short_version      varchar2(20 char)
)
    parallel;

