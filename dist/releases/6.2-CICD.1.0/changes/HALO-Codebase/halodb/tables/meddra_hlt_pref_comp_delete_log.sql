-- liquibase formatted sql
-- changeset HALODB:1764329689223 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\meddra_hlt_pref_comp_delete_log.sql
-- sqlcl_snapshot src/database/halodb/tables/meddra_hlt_pref_comp_delete_log.sql:null:9ac1ffa56bb7d770a8c052cdbd2117ebbf68f3fd:create

create table halodb.meddra_hlt_pref_comp_delete_log (
    deleted_rowid           varchar2(20 char),
    deleted_by              varchar2(60 char),
    session_id              varchar2(20 char),
    deleted_timestamp       timestamp(6),
    entity_id               number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    pk                      number default ( halo.seq_meddra_hlt_pref_comp_delete_log_pk.nextval ) not null enable,
    meddra_hlt_pref_comp_id number not null
        enable novalidate
)
    parallel;

