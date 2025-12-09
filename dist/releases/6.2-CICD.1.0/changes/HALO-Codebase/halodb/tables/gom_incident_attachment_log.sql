-- liquibase formatted sql
-- changeset HALODB:1764329662006 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_incident_attachment_log.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_incident_attachment_log.sql:null:4c03875eb919fdc620384258e67ae5f1bb3130a3:create

create table halodb.gom_incident_attachment_log (
    incident_number varchar2(20 byte),
    master_id       number,
    attachment_id   varchar2(100 byte),
    attachment_url  clob,
    is_processed    number(1, 0),
    entity_id       number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

