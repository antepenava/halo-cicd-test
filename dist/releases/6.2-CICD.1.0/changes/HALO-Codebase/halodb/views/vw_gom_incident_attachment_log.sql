-- liquibase formatted sql
-- changeset HALODB:1764329899360 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_incident_attachment_log.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_incident_attachment_log.sql:null:49a8eab65b721f07479e77d52099870cafe62713:create

create or replace force editionable view halodb.vw_gom_incident_attachment_log (
    incident_number,
    master_id,
    attachment_id,
    attachment_url,
    is_processed
) as
    select
        src.incident_number,
        src.master_id,
        src.attachment_id,
        src.attachment_url,
        src.is_processed
    from
        halodb.gom_incident_attachment_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

