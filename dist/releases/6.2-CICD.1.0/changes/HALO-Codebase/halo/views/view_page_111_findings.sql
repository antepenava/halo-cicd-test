-- liquibase formatted sql
-- changeset HALO:1764329061622 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_page_111_findings.sql
-- sqlcl_snapshot src/database/halo/views/view_page_111_findings.sql:null:b4579034b65c55ce6cab690a0a4992bd4794e89b:create

create or replace force editionable view halo.view_page_111_findings (
    master_id,
    revision,
    current_revision,
    id,
    relevant_for_psmf,
    overall_status,
    local_id,
    category_heading_from_audit_report,
    category_detailed,
    description_of_observation,
    finding_date,
    reference,
    is_considered_external,
    comments,
    audit_plan_id,
    audit_start_date,
    audit_report_id,
    audit_title,
    capa_action_id,
    action_responsible_function,
    action_responsible_area,
    immediate_actins,
    capa_summary_for_psmf,
    capa_notes,
    planned_resolution_date,
    summary_of_resolution,
    capa_actual_resolution_date
) as
    select
        gpc.child_id                      as master_id,
        gpc.child_revision                as revision,
        gpc.child_current_revision        as current_revision,
        gpc.child_char255_10              as id,
        gom_decode_yesno(gpc.child_num_4) as relevant_for_psmf,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 525
                and lv_numval1 = gpc.child_num_3
        )                                 as overall_status,
        gpc.child_char255_3               as local_id,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 96
                and lv_numval1 = gpc.child_num_1
        )                                 as category_heading_from_audit_report,
        gpc.child_num_2                   as category_detailed,
        gpc.child_char4000_1              as description_of_observation,
        gpc.child_date_3                  as finding_date,
        gpc.child_char4000_2              as reference,
        gom_decode_yesno(gpc.child_num_5) as is_considered_external,
        gpc.child_char4000_6              as comments,
        gpc.child_char255_6               as audit_plan_id,
        gpc.child_date_4                  as audit_start_date,
        gpc.child_char255_15              as audit_report_id,
        gpc.child_char255_4               as audit_title,
        gpc.child_char255_5               as capa_action_id,
        gpc.child_char255_1               as action_responsible_function,
        gpc.child_char255_2               as action_responsible_area,
        gpc.child_char4000_7              as immediate_actins,
        gpc.child_clob_1                  as capa_summary_for_psmf,
        gpc.child_char255_7               as capa_notes,
        gpc.child_date_1                  as planned_resolution_date,
        gpc.child_clob_2                  as summary_of_resolution,
        gpc.child_date_2                  as capa_actual_resolution_date
    from
        gom_process_child gpc
    where
            child_current_revision = 1
        and page_id = 111;

