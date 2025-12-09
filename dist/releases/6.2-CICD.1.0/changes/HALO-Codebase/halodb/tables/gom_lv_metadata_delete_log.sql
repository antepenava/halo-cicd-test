-- liquibase formatted sql
-- changeset HALODB:1764329663006 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_lv_metadata_delete_log.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_lv_metadata_delete_log.sql:null:b3068f3a25e3613a34a11ce5017d1f20636e2521:create

create table halodb.gom_lv_metadata_delete_log (
    deleted_rowid      varchar2(20 char),
    deleted_by         varchar2(60 char),
    session_id         varchar2(20 char),
    deleted_timestamp  timestamp(6),
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    pk                 number default ( halo.seq_gom_lv_metadata_delete_log_pk.nextval ) not null enable,
    gom_lv_metadata_id number
)
    parallel;

alter table halodb.gom_lv_metadata_delete_log
    add constraint gom_lv_metadata_delete_log_deleted_rowid_nn check ( deleted_rowid is not null ) enable;

