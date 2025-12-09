-- liquibase formatted sql
-- changeset HALODB:1764329714570 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\npcg_load.sql
-- sqlcl_snapshot src/database/halodb/tables/npcg_load.sql:null:6d05cde7130dd3e4a81fd70d7c16626d453f2297:create

create table halodb.npcg_load (
    npcg_id           number,
    npcg_name         varchar2(2000 char),
    npcg_name_desc    varchar2(2000 char),
    created_date      date default current_timestamp,
    last_updated_date date,
    npcg_recur_id     number,
    other_agency      varchar2(2000 char),
    entity_id         number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
)
    parallel;

