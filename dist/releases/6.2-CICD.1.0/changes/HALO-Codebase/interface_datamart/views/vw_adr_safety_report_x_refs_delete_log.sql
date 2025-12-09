-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329954242 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_adr_safety_report_x_refs_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_adr_safety_report_x_refs_delete_log.sql:null:433d0807dd4d93887dfaab9aac4331c5f00589f0:create

create or replace force editionable view interface_datamart.vw_adr_safety_report_x_refs_delete_log (
    pk,
    adr_safety_report_x_refs_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_e2br3_c_x_references_id as adr_safety_report_x_refs_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.vw_gom_e2br3_c_x_references_delete_log src;

