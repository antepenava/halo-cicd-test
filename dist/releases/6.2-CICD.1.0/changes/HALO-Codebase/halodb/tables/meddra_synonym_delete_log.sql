-- liquibase formatted sql
-- changeset HALODB:1764329694834 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\meddra_synonym_delete_log.sql
-- sqlcl_snapshot src/database/halodb/tables/meddra_synonym_delete_log.sql:null:95f4bd9167b1cca1f4081289b9ab880e04d1986e:create

create table halodb.meddra_synonym_delete_log (
    deleted_rowid     varchar2(20 char),
    deleted_by        varchar2(60 char),
    session_id        varchar2(20 char),
    deleted_timestamp timestamp(6),
    entity_id         number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    pk                number default ( halo.seq_meddra_synonym_delete_log_pk.nextval ) not null enable,
    meddra_synonym_id number not null enable
)
    parallel;

