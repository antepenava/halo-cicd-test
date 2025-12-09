-- liquibase formatted sql
-- changeset HALODB:1764329689837 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\meddra_low_level_term_delete_log.sql
-- sqlcl_snapshot src/database/halodb/tables/meddra_low_level_term_delete_log.sql:null:b75939124ba30aea8854f341e0db8a8f97c33751:create

create table halodb.meddra_low_level_term_delete_log (
    deleted_rowid            varchar2(20 char),
    deleted_by               varchar2(60 char),
    session_id               varchar2(20 char),
    deleted_timestamp        timestamp(6),
    entity_id                number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    pk                       number default ( halo.seq_meddra_low_level_term_delete_log_pk.nextval ) not null enable,
    meddra_low_level_term_id number not null enable
)
    parallel;

