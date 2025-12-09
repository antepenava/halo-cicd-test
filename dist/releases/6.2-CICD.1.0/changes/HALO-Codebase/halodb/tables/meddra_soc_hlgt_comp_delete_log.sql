-- liquibase formatted sql
-- changeset HALODB:1764329694348 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\meddra_soc_hlgt_comp_delete_log.sql
-- sqlcl_snapshot src/database/halodb/tables/meddra_soc_hlgt_comp_delete_log.sql:null:1e85e253441e4741d7a0b57b6afd11a8c88a6973:create

create table halodb.meddra_soc_hlgt_comp_delete_log (
    deleted_rowid           varchar2(20 char),
    deleted_by              varchar2(60 char),
    session_id              varchar2(20 char),
    deleted_timestamp       timestamp(6),
    entity_id               number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    pk                      number default ( halo.seq_meddra_soc_hlgt_comp_delete_log_pk.nextval ) not null enable,
    meddra_soc_hlgt_comp_id number not null enable
)
    parallel;

