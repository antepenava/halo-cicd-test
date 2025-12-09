-- liquibase formatted sql
-- changeset HALODB:1764329683723 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\idf_formulation_delete_log.sql
-- sqlcl_snapshot src/database/halodb/tables/idf_formulation_delete_log.sql:null:c5fa626451440270f3044807ac634b7701974900:create

create table halodb.idf_formulation_delete_log (
    pk                 number default ( halo.seq_idf_formulation_delete_log_pk.nextval ) not null disable,
    idf_formulation_id number not null disable,
    deleted_rowid      varchar2(20 char),
    deleted_by         varchar2(60 char),
    session_id         varchar2(20 char),
    deleted_timestamp  timestamp(6),
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null disable
);

alter table halodb.idf_formulation_delete_log
    add constraint idf_formulation_delete_log_deleted_rowid_nn check ( deleted_rowid is not null ) disable;

