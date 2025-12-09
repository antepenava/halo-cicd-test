-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329953903 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_adr_safety_report_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_adr_safety_report_delete_log.sql:null:f09214d8946ccd3d286bede241df01845771fbbe:create

create or replace force editionable view interface_datamart.vw_adr_safety_report_delete_log (
    pk,
    adr_safety_report_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_e2br3_c_id as adr_safety_report_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.vw_gom_e2br3_c_delete_log src;

