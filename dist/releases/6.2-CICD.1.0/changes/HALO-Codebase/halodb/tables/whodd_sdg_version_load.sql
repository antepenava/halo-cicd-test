-- liquibase formatted sql
-- changeset HALODB:1764329733909 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_sdg_version_load.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_sdg_version_load.sql:null:5f6d65c23168900f72c316793f22e75fc34dad02:create

create table halodb.whodd_sdg_version_load (
    version            varchar2(60 char),
    short_version      varchar2(20 char),
    language_code      varchar2(5 char),
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    last_modified_date timestamp(6) default current_timestamp not null enable
)
    parallel;

