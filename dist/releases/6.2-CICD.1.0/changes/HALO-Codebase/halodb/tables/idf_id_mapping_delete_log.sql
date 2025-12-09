-- liquibase formatted sql
-- changeset HALODB:1764329683961 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\idf_id_mapping_delete_log.sql
-- sqlcl_snapshot src/database/halodb/tables/idf_id_mapping_delete_log.sql:null:ec77781a0cb5fd07e288f40f0e0640edceb45a54:create

create table halodb.idf_id_mapping_delete_log (
    pk                number default ( halo.seq_idf_id_mapping_delete_log_pk.nextval ) not null disable,
    idf_id_mapping_id number not null disable,
    deleted_rowid     varchar2(20 char),
    deleted_by        varchar2(60 char),
    session_id        varchar2(20 char),
    deleted_timestamp timestamp(6),
    entity_id         number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null disable
);

alter table halodb.idf_id_mapping_delete_log
    add constraint idf_id_mapping_delete_log_deleted_rowid_nn check ( deleted_rowid is not null ) disable;

