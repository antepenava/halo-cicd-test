-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329982930 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mir_clinical_event_info_code_choice_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mir_clinical_event_info_code_choice_delete_log.sql:null:83bcfb1f29ca08a524f4cba835a88b13525cc1a9:create

create or replace force editionable view interface_datamart.vw_mir_clinical_event_info_code_choice_delete_log (
    pk,
    mir_clinical_event_info_code_choice_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mir_clinical_event_info_code_choice_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mir_clinical_event_info_code_choice_delete_log src;

