-- liquibase formatted sql
-- changeset HALO:1764329057131 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_mir_contact_info_reporter_normalized.sql
-- sqlcl_snapshot src/database/halo/views/view_mir_contact_info_reporter_normalized.sql:null:9049ac4a49ea18744b2dd9bebf4dfbf8191f2839:create

create or replace force editionable view halo.view_mir_contact_info_reporter_normalized (
    mir_contact_info_reporter_id,
    mir_reporter_details_id,
    status_reporter,
    mir_reporter_details_type_id,
    other_reporter_type_text,
    master_id,
    revision,
    created_date,
    last_modified_date
) as
    select
        mir_contact_info_reporter_id,
        mir_contact_info_mfr_rep_details_id mir_reporter_details_id,
        status_reporter,
        mir_reporter_details_type_id,
        other_reporter_type_text,
        master_id,
        revision,
        created_date,
        last_modified_date
    from
        mir_contact_info_reporter
    where
        mir_reporter_details_type_id = 1
    union all
    select
        mir_contact_info_reporter_id,
        mir_contact_info_auth_rep_details_id mir_reporter_details_id,
        status_reporter,
        mir_reporter_details_type_id,
        other_reporter_type_text,
        master_id,
        revision,
        created_date,
        last_modified_date
    from
        mir_contact_info_reporter
    where
        mir_reporter_details_type_id = 2
    union all
    select
        mir_contact_info_reporter_id,
        mir_contact_info_other_rep_details_id mir_reporter_details_id,
        status_reporter,
        mir_reporter_details_type_id,
        other_reporter_type_text,
        master_id,
        revision,
        created_date,
        last_modified_date
    from
        mir_contact_info_reporter
    where
        mir_reporter_details_type_id = 3;

