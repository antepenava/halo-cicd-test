-- liquibase formatted sql
-- changeset HALODB:1764329662058 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_incident_import_log.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_incident_import_log.sql:null:0679c5785e6a6feac17ec9bdfe5c0e71fbc0315f:create

create table halodb.gom_incident_import_log (
    incident_number varchar2(20 byte),
    is_migrated     number(1, 0),
    master_id       number,
    master_type     number(1, 0),
    import_status   varchar2(255 char),
    error_message   varchar2(255 char),
    import_date     timestamp(6),
    revision        number,
    doc_json        clob,
    incident_json   clob,
    entity_id       number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

create unique index halodb.gom_incident_import_log_pk on
    halodb.gom_incident_import_log (
        incident_number,
        master_id,
        master_type
    );

alter table halodb.gom_incident_import_log
    add constraint gom_incident_import_log_pk
        primary key ( incident_number,
                      master_id,
                      master_type )
            using index halodb.gom_incident_import_log_pk enable;

