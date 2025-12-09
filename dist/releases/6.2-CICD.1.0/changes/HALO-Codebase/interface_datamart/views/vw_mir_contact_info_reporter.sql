-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329983079 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mir_contact_info_reporter.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mir_contact_info_reporter.sql:null:13f2b8b36bab97352e3aa4edcb1927bd9d30da80:create

create or replace force editionable view interface_datamart.vw_mir_contact_info_reporter (
    mir_contact_info_reporter_id,
    mir_contact_info_auth_rep_details_id,
    mir_contact_info_mfr_rep_details_id,
    mir_contact_info_other_rep_details_id,
    mir_reporter_details_type_id,
    master_id,
    revision,
    status_reporter,
    other_reporter_type_text,
    created_date,
    last_modified_date,
    source_rowid
) as
    select
        src.mir_contact_info_reporter_id,
        src.mir_contact_info_auth_rep_details_id,
        src.mir_contact_info_mfr_rep_details_id,
        src.mir_contact_info_other_rep_details_id,
        src.mir_reporter_details_type_id,
        src.master_id,
        src.revision,
        src.status_reporter,
        src.other_reporter_type_text,
        src.created_date,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_mir_contact_info_reporter src;

