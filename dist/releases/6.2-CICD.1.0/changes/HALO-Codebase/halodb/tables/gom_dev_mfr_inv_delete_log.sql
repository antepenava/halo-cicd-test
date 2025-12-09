-- liquibase formatted sql
-- changeset HALODB:1764329648160 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_dev_mfr_inv_delete_log.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_dev_mfr_inv_delete_log.sql:null:a34316a941914cb5dd2bde330828c2b6ece4ccb1:create

create table halodb.gom_dev_mfr_inv_delete_log (
    gom_dev_mfr_inv_id number not null enable,
    deleted_rowid      varchar2(20 char),
    deleted_by         varchar2(60 char),
    session_id         varchar2(20 char),
    deleted_timestamp  timestamp(6),
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    pk                 number default ( halo.seq_gom_dev_mfr_inv_delete_log_pk.nextval ) not null enable
);

alter table halodb.gom_dev_mfr_inv_delete_log
    add constraint gom_dev_mfr_inv_delete_log_deleted_rowid_nn check ( deleted_rowid is not null ) enable;

