-- liquibase formatted sql
-- changeset HALO:1764329065552 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_page_42.sql
-- sqlcl_snapshot src/database/halo/views/view_page_42.sql:null:17969a8a91d42f9c565583fa61535bacf22cd976:create

create or replace force editionable view halo.view_page_42 (
    master_id,
    master_url,
    master_description,
    master_notes,
    master_title,
    master_type,
    master_orgentity_id,
    p42_audit_id,
    p42_audit_report_id,
    p42_auditees,
    p42_auditee_type,
    p42_include_psmf,
    p42_audit_description,
    p42_audit_location,
    p42_audit_summary,
    p42_pv_related_main_findings,
    p42_planned_audit_date,
    p42_planned_audit_end_date,
    p42_actual_audit_date,
    p42_actual_audit_end_date,
    p42_report_date,
    p42_initial_capa_plan,
    p42_final_capa_plan
) as
    select
        gm.master_id,
        gm.master_url,
        gm.master_description,
        gm.master_notes,
        gm.master_title,
        (
            select
                type
            from
                view_master_types
            where
                type_id = gm.master_type
        )                as type,
        gm.master_orgentity_id,
        child_char255_1  as p42_audit_id,
        child_char255_2  as p42_audit_report_id,
        (
            select
                master_title
            from
                gom_process_master
            where
                    master_id = child_num_2
                and current_revision = 1
                and nvl(master_deactivated, 0) = 0
        )                as p42_auditees,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 99
                and lv_numval1 = child_num_1
        )                as p42_auditee_type,
        decode(child_num_3, 1, 'Yes', 0, 'No',
               null)     as p42_include_psmf,
        child_char4000_1 as p42_audit_description,
        child_char255_3  as p42_audit_location,
        child_char255_4  as p42_audit_summary,
        child_char255_5  as p42_pv_related_main_findings,
        child_date_1     as p42_planned_audit_date,
        child_date_5     as p42_planned_audit_end_date,
        child_date_6     as p42_actual_audit_date,
        child_date_7     as p42_actual_audit_end_date,
        child_date_2     as p42_report_date,
        child_date_3     as p42_initial_capa_plan,
        child_date_4     as p42_final_capa_plan
    from
             gom_process_master gm
        join gom_process_child on gm.master_id = child_id
                                  and gm.revision = child_revision
    where
            gm.current_revision = 1
        and nvl(gm.master_deactivated, 0) = 0
        and page_id = 42
        and gm.master_wf_id = 301;

