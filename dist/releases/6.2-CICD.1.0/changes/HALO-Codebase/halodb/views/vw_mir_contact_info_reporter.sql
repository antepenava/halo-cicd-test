-- liquibase formatted sql
-- changeset HALODB:1764329926932 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mir_contact_info_reporter.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mir_contact_info_reporter.sql:null:03002298b76794605a835db60076c3cf37d78e76:create

create or replace force editionable view halodb.vw_mir_contact_info_reporter (
    mir_contact_info_reporter_id,
    mir_contact_info_auth_rep_details_id,
    mir_contact_info_mfr_rep_details_id,
    mir_contact_info_other_rep_details_id,
    status_reporter,
    mir_reporter_details_type_id,
    other_reporter_type_text,
    master_id,
    revision,
    created_date,
    last_modified_date
) as
    select
        src.mir_contact_info_reporter_id,
        src.mir_contact_info_auth_rep_details_id,
        src.mir_contact_info_mfr_rep_details_id,
        src.mir_contact_info_other_rep_details_id,
        src.status_reporter,
        src.mir_reporter_details_type_id,
        src.other_reporter_type_text,
        src.master_id,
        src.revision,
        src.created_date,
        src.last_modified_date
    from
        halodb.mir_contact_info_reporter src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

