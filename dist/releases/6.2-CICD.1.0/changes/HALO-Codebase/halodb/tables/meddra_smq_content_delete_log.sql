-- liquibase formatted sql
-- changeset HALODB:1764329693418 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\meddra_smq_content_delete_log.sql
-- sqlcl_snapshot src/database/halodb/tables/meddra_smq_content_delete_log.sql:null:12a0f9a7245fd18a1d4c4ffd8eb19c0cdf8b3150:create

create table halodb.meddra_smq_content_delete_log (
    deleted_rowid         varchar2(20 char),
    deleted_by            varchar2(60 char),
    session_id            varchar2(20 char),
    deleted_timestamp     timestamp(6),
    entity_id             number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    pk                    number default ( halo.seq_meddra_smq_content_delete_log_pk.nextval ) not null enable,
    meddra_smq_content_id number not null enable
)
    parallel;

