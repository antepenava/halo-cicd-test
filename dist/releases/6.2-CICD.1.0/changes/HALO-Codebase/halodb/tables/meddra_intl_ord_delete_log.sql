-- liquibase formatted sql
-- changeset HALODB:1764329689618 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\meddra_intl_ord_delete_log.sql
-- sqlcl_snapshot src/database/halodb/tables/meddra_intl_ord_delete_log.sql:null:d2ae704da77c6d4345ae7f273f1af1ace6a38e82:create

create table halodb.meddra_intl_ord_delete_log (
    deleted_rowid      varchar2(20 char),
    deleted_by         varchar2(60 char),
    session_id         varchar2(20 char),
    deleted_timestamp  timestamp(6),
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    pk                 number default ( halo.seq_meddra_intl_ord_delete_log_pk.nextval ) not null enable,
    meddra_intl_ord_id number not null enable
)
    parallel;

