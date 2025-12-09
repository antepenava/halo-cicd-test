-- liquibase formatted sql
-- changeset HALODB:1764329683096 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\idf_drug_en_delete_log.sql
-- sqlcl_snapshot src/database/halodb/tables/idf_drug_en_delete_log.sql:null:8fac7e455805117829ac7954850abc6b770ff656:create

create table halodb.idf_drug_en_delete_log (
    pk                number default ( halo.seq_idf_drug_en_delete_log_pk.nextval ) not null disable,
    idf_drug_en_id    number not null disable,
    deleted_rowid     varchar2(20 char),
    deleted_by        varchar2(60 char),
    session_id        varchar2(20 char),
    deleted_timestamp timestamp(6),
    entity_id         number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null disable
);

alter table halodb.idf_drug_en_delete_log
    add constraint idf_drug_en_delete_log_deleted_rowid_nn check ( deleted_rowid is not null ) disable;

