-- liquibase formatted sql
-- changeset HALODB:1764329697452 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\mir_dev_ukab_cert_num_delete_log.sql
-- sqlcl_snapshot src/database/halodb/tables/mir_dev_ukab_cert_num_delete_log.sql:null:6559109bffa0c4faba3bb946759da13ead8da67e:create

create table halodb.mir_dev_ukab_cert_num_delete_log (
    deleted_rowid            varchar2(20 char),
    deleted_by               varchar2(60 char),
    session_id               varchar2(20 char),
    deleted_timestamp        timestamp(6),
    entity_id                number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    mir_dev_ukab_cert_num_id number
);

alter table halodb.mir_dev_ukab_cert_num_delete_log
    add constraint mir_dev_ukab_cert_num_delete_log_deleted_rowid_nn check ( deleted_rowid is not null ) enable;

