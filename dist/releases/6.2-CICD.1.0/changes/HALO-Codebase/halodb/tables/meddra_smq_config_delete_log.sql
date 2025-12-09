-- liquibase formatted sql
-- changeset HALODB:1764329693164 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\meddra_smq_config_delete_log.sql
-- sqlcl_snapshot src/database/halodb/tables/meddra_smq_config_delete_log.sql:null:e1f9bbf1eb43ffdb7ee03e12b6459639eb23eb31:create

create table halodb.meddra_smq_config_delete_log (
    deleted_rowid        varchar2(20 char),
    deleted_by           varchar2(60 char),
    session_id           varchar2(20 char),
    deleted_timestamp    timestamp(6),
    entity_id            number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    pk                   number default ( halo.seq_meddra_smq_config_delete_log_pk.nextval ) not null enable,
    meddra_smq_config_id number not null enable
)
    parallel;

