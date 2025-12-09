-- liquibase formatted sql
-- changeset HALODB:1764329695061 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\meddra_to_icd_load_delete_log.sql
-- sqlcl_snapshot src/database/halodb/tables/meddra_to_icd_load_delete_log.sql:null:b30bf2f9f46f79588f547d74c8ae933e5c9f9d60:create

create table halodb.meddra_to_icd_load_delete_log (
    deleted_rowid         varchar2(20 char),
    deleted_by            varchar2(60 char),
    session_id            varchar2(20 char),
    deleted_timestamp     timestamp(6),
    entity_id             number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    pk                    number default ( halo.seq_meddra_to_icd_load_delete_log_pk.nextval ) not null enable,
    meddra_to_icd_load_id number not null enable
);

