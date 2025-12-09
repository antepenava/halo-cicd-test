-- liquibase formatted sql
-- changeset HALODB:1764329929231 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mir_initial_reporter_info.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mir_initial_reporter_info.sql:null:5f9a97eb251d1c9e6dbb50deffd99482882b5752:create

create or replace force editionable view halodb.vw_mir_initial_reporter_info (
    mir_initial_reporter_info_id,
    mir_reporter_details_id,
    initial_reporter_role,
    initial_reporter_role_other,
    hc_fac_report_num,
    master_id,
    revision,
    created_date,
    allow_contact_flag,
    last_modified_date
) as
    select
        src.mir_initial_reporter_info_id,
        src.mir_reporter_details_id,
        src.initial_reporter_role,
        src.initial_reporter_role_other,
        src.hc_fac_report_num,
        src.master_id,
        src.revision,
        src.created_date,
        src.allow_contact_flag,
        src.last_modified_date
    from
        halodb.mir_initial_reporter_info src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

