-- liquibase formatted sql
-- changeset HALODB:1764329690533 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\meddra_release_load.sql
-- sqlcl_snapshot src/database/halodb/tables/meddra_release_load.sql:null:990441fc144306949dcf1c8b71bda088465c089f:create

create table halodb.meddra_release_load (
    meddra_version     number(8, 1) not null enable,
    language_code      varchar2(5 char) not null enable,
    language_name      varchar2(4000 char),
    filler1            varchar2(2000 char),
    filler2            varchar2(2000 char),
    filler3            varchar2(2000 char),
    last_modified_date timestamp(6) default current_timestamp not null enable,
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
)
    parallel;

