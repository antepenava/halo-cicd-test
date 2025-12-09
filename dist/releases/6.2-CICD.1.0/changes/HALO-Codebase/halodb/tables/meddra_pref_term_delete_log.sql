-- liquibase formatted sql
-- changeset HALODB:1764329690052 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\meddra_pref_term_delete_log.sql
-- sqlcl_snapshot src/database/halodb/tables/meddra_pref_term_delete_log.sql:null:ee5a1619f752b4aefd91832338661ad12ad77922:create

create table halodb.meddra_pref_term_delete_log (
    deleted_rowid       varchar2(20 char),
    deleted_by          varchar2(60 char),
    session_id          varchar2(20 char),
    deleted_timestamp   timestamp(6),
    entity_id           number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    pk                  number default ( halo.seq_meddra_pref_term_delete_log_pk.nextval ) not null enable,
    meddra_pref_term_id number not null enable
)
    parallel;

