-- liquibase formatted sql
-- changeset HALO:1764329061345 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_page_104_studies.sql
-- sqlcl_snapshot src/database/halo/views/view_page_104_studies.sql:null:92d8e324afbd3182ca55d31b995607a62d4525f4:create

create or replace force editionable view halo.view_page_104_studies (
    master_id,
    revision,
    current_revision,
    study_status,
    study_phase,
    study_period_start,
    study_period_end_planned,
    study_period_end_actual,
    sponsor,
    territory_notes,
    objectives,
    keywords,
    focus,
    enrollment,
    protocol_no,
    protocol_title,
    study_project_id,
    eudra_ct_number,
    trial_id,
    active_ingredients,
    study_drug_identifier,
    study_pass_status,
    study_pass_status_eu,
    study_paes_status
) as
    select
        gpc.child_id               as master_id,
        gpc.child_revision         as revision,
        gpc.child_current_revision as current_revision,
        gpc.child_char255_2        as study_status,
        gpc.child_char255_3        as study_phase,
        gpc.child_date_1           as study_period_start,
        gpc.child_date_3           as study_period_end_planned,
        gpc.child_date_2           as study_period_end_actual,
        gpc.child_char255_1        as sponsor,
        gpc.child_char4000_6       as territory_notes,
        gpc.child_char4000_5       as objectives,
        gpc.child_char4000_2       as keywords,
        gpc.child_char4000_3       as focus,
        gpc.child_char4000_4       as enrollment,
        gpc.child_char255_17       as protocol_no,
        gpc.child_char255_18       as protocol_title,
        gpc.child_char255_10       as study_project_id,
        gpc.child_char255_9        as eudra_ct_number,
        gpc.child_char255_11       as trial_id,
        gpc.child_char255_12       as active_ingredients,
        gpc.child_char255_13       as study_drug_identifier,
        gpc.child_char255_14       as study_pass_status,
        gpc.child_char255_16       as study_pass_status_eu,
        gpc.child_char255_15       as study_paes_status
    from
        gom_process_child gpc
    where
            child_current_revision = 1
        and page_id = 104;

