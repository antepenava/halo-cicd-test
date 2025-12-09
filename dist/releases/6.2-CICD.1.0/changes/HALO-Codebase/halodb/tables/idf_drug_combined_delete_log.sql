-- liquibase formatted sql
-- changeset HALODB:1764329682905 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\idf_drug_combined_delete_log.sql
-- sqlcl_snapshot src/database/halodb/tables/idf_drug_combined_delete_log.sql:null:2d86886fe03af9a2654a76d2a51f82b68b490a0f:create

create table halodb.idf_drug_combined_delete_log (
    pk                   number default ( halo.seq_idf_drug_combined_delete_log_pk.nextval ) not null disable,
    idf_drug_combined_id number not null disable,
    deleted_rowid        varchar2(20 char),
    deleted_by           varchar2(60 char),
    session_id           varchar2(20 char),
    deleted_timestamp    timestamp(6),
    entity_id            number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null disable
);

alter table halodb.idf_drug_combined_delete_log
    add constraint idf_drug_combined_delete_log_deleted_rowid_nn check ( deleted_rowid is not null ) disable;

