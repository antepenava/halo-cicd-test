-- liquibase formatted sql
-- changeset HALODB:1764329688121 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\meddra_full_delete_log.sql
-- sqlcl_snapshot src/database/halodb/tables/meddra_full_delete_log.sql:null:812e7088be0d3022f4d2521de8b9a80e06cba225:create

create table halodb.meddra_full_delete_log (
    deleted_rowid     varchar2(20 char),
    deleted_by        varchar2(60 char),
    session_id        varchar2(20 char),
    deleted_timestamp timestamp(6),
    entity_id         number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    pk                number default ( halo.seq_meddra_full_delete_log_pk.nextval ) not null enable,
    meddra_full_id    number not null
        enable novalidate
)
    parallel;

