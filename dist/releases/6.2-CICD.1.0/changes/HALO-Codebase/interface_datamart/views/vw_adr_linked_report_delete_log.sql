-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329950812 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_adr_linked_report_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_adr_linked_report_delete_log.sql:null:b384f5c0132e38ec54d7eb9dd128e9ad56be1d78:create

create or replace force editionable view interface_datamart.vw_adr_linked_report_delete_log (
    pk,
    adr_linked_report_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_e2br3_c_1_10_r_id as adr_linked_report_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.vw_gom_e2br3_c_1_10_r_delete_log src;

