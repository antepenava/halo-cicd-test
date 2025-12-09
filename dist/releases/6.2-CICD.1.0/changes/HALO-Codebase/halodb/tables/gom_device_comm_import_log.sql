-- liquibase formatted sql
-- changeset HALODB:1764329649041 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_device_comm_import_log.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_device_comm_import_log.sql:null:4162a15aa66ffd219f6a0df1fa472eb1b42d1ac1:create

create table halodb.gom_device_comm_import_log (
    batch_id                      number,
    inc_number                    varchar2(50 char),
    comm_version                  number,
    master_id                     number,
    revision                      number,
    import_status                 varchar2(50 char),
    error_message                 clob,
    version_json                  clob,
    doc_json                      clob,
    import_date                   date,
    entity_id                     number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    gom_device_comm_import_log_id number default ( halo.seq_gom_device_comm_import_log_pk.nextval ) not null enable
)
    parallel;

alter table halodb.gom_device_comm_import_log
    add constraint gom_device_comm_import_log_master_id_nn check ( master_id is not null ) enable;

alter table halodb.gom_device_comm_import_log
    add constraint gom_device_comm_import_log_revision_nn check ( revision is not null ) enable;

