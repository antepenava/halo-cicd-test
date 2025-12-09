-- liquibase formatted sql
-- changeset HALO:1764329021661 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\gom_sitesprograms.sql
-- sqlcl_snapshot src/database/halo/views/gom_sitesprograms.sql:null:ac5e0f385fff60c37f09314032252abaf2789527:create

create or replace force editionable view halo.gom_sitesprograms (
    sp_active_patients,
    sp_category,
    current_revision,
    sp_id,
    revision,
    sp_duration,
    sp_handling_orgentity_role,
    sp_involved_orgentity,
    sp_no_end,
    sp_other_org_involved,
    page_id,
    sp_planned_enrolments,
    sp_primary_contact,
    sp_primary_contact_email,
    sp_enddate,
    sp_end_date_expected,
    sp_handling_orgentity,
    sp_startdate,
    sp_status,
    sp_therapeutic_area,
    sp_patient_touchpoints
) as
    select
        child_char255_2,
        child_num_2,
        child_current_revision,
        child_id,
        child_revision,
        child_char255_6,
        child_num_10,
        child_num_9,
        child_num_5,
        child_num_8,
        page_id,
        child_char255_1,
        child_num_4,
        child_char255_4,
        child_date_3,
        child_date_2,
        child_num_7,
        child_date_1,
        child_num_3,
        child_num_1,
        child_char255_3
    from
        gom_process_child
    where
        page_id = 45
with check option;

