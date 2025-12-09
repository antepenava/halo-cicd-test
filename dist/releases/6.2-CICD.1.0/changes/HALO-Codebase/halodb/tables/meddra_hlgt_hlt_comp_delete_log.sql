-- liquibase formatted sql
-- changeset HALODB:1764329688773 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\meddra_hlgt_hlt_comp_delete_log.sql
-- sqlcl_snapshot src/database/halodb/tables/meddra_hlgt_hlt_comp_delete_log.sql:null:5b953643d0be805ac2d7c9e70ea125d367744508:create

create table halodb.meddra_hlgt_hlt_comp_delete_log (
    deleted_rowid           varchar2(20 char),
    deleted_by              varchar2(60 char),
    session_id              varchar2(20 char),
    deleted_timestamp       timestamp(6),
    entity_id               number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    pk                      number default ( halo.seq_meddra_hlgt_hlt_comp_delete_log_pk.nextval ) not null enable,
    meddra_hlgt_hlt_comp_id number not null
        enable novalidate
)
    parallel;

