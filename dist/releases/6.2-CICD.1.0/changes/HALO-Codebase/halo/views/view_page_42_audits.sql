-- liquibase formatted sql
-- changeset HALO:1764329065661 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_page_42_audits.sql
-- sqlcl_snapshot src/database/halo/views/view_page_42_audits.sql:null:338eb8d045be4db1661ff4b4197cb901a200b6fd:create

create or replace force editionable view halo.view_page_42_audits (
    master_id,
    revision,
    current_revision,
    id,
    audit_report_id,
    auditees,
    type_of_auditee,
    include_in_psmf,
    audit_description,
    audit_location,
    conclusions,
    pv_releated_main_findings,
    planned_start_date,
    planned_end_date,
    actual_start_date,
    actual_end_date,
    date_of_report,
    date_of_initial_capa_plan,
    date_of_final_capa_plan
) as
    select
        gpc.child_id                      as master_id,
        gpc.child_revision                as revision,
        gpc.child_current_revision        as current_revision,
        gpc.child_char255_1               as id,
        gpc.child_char255_2               as audit_report_id,
        (
            select
                orgentity
            from
                view_orgentities_all
            where
                orgentity_id = gpc.child_num_2
        )                                 as auditees,
        gpc.child_num_1                   as type_of_auditee,
        gom_decode_yesno(gpc.child_num_3) as include_in_psmf,
        gpc.child_char4000_1              as audit_description,
        gpc.child_char255_3               as audit_location,
        gpc.child_char255_4               as conclusions,
        gpc.child_char255_5               as pv_releated_main_findings,
        gpc.child_date_1                  as planned_start_date,
        gpc.child_date_5                  as planned_end_date,
        gpc.child_date_6                  as actual_start_date,
        gpc.child_date_7                  as actual_end_date,
        gpc.child_date_2                  as date_of_report,
        gpc.child_date_3                  as date_of_initial_capa_plan,
        gpc.child_date_4                  as date_of_final_capa_plan
    from
        gom_process_child gpc
    where
            child_current_revision = 1
        and page_id = 42;

