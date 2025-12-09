-- liquibase formatted sql
-- changeset HALODB:1764329688294 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\meddra_hierarchy_delete_log.sql
-- sqlcl_snapshot src/database/halodb/tables/meddra_hierarchy_delete_log.sql:null:668c0963a59d08414dc6198a75b0d147c69d3e33:create

create table halodb.meddra_hierarchy_delete_log (
    deleted_rowid       varchar2(20 char),
    deleted_by          varchar2(60 char),
    session_id          varchar2(20 char),
    deleted_timestamp   timestamp(6),
    entity_id           number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    pk                  number default ( halo.seq_meddra_hierarchy_delete_log_pk.nextval ) not null enable,
    meddra_hierarchy_id number not null
        enable novalidate
)
    parallel;

