-- liquibase formatted sql
-- changeset HALODB:1764329648550 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_dev_si_period_delete_log.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_dev_si_period_delete_log.sql:null:01d448974bc0590fa93d5180696f218bc1f45918:create

create table halodb.gom_dev_si_period_delete_log (
    gom_dev_si_period_id number not null enable,
    deleted_rowid        varchar2(80 char),
    deleted_by           varchar2(240 char),
    session_id           varchar2(80 char),
    deleted_timestamp    timestamp(6),
    entity_id            number(22, 0) default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    pk                   number default ( halo.seq_gom_dev_si_period_delete_log_pk.nextval ) not null enable
);

alter table halodb.gom_dev_si_period_delete_log
    add constraint gom_dev_si_period_delete_log_deleted_rowid_nn check ( deleted_rowid is not null ) enable;

