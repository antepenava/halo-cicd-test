-- liquibase formatted sql
-- changeset HALODB:1764329732370 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_crt_jp_version_load.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_crt_jp_version_load.sql:null:e6b65927465277060bc5530281cce49592bd76fb:create

create table halodb.whodd_crt_jp_version_load (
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

