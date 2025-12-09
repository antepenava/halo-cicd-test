-- liquibase formatted sql
-- changeset HALO:1764329061506 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_page_111.sql
-- sqlcl_snapshot src/database/halo/views/view_page_111.sql:null:4724edaf5719696b48140bf50eb7a04e75975e5f:create

create or replace force editionable view halo.view_page_111 (
    master_id,
    master_url,
    master_description,
    master_notes,
    master_title,
    master_type,
    master_orgentity_id,
    p111_audit_report_id,
    p111_audit_title,
    p111_capa_action_id,
    p111_responsible,
    p111_responsible_area,
    p111_immediate_action,
    p111_capa,
    p111_psmf_relevant,
    p111_status,
    p111_local_id,
    p111_category,
    p111_category_detailed,
    p111_description,
    p111_finding_date,
    p111_reference,
    p111_psmf_external,
    p111_from_previously_listed,
    p111_comments,
    p111_deadline,
    p111_resolution,
    p111_date_actual,
    same_issue_count,
    p111_audit_plan_id,
    p111_audit_start_date,
    p111_capa_notes,
    p111_category_freetext,
    p111_category_detailed_freetext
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
        )                  type,
        gm.master_orgentity_id,
        c.child_char255_15 as p111_audit_report_id,
        c.child_char255_4  as p111_audit_title,
        c.child_char255_5  as p111_capa_action_id,
        c.child_char255_1  as p111_responsible,
        c.child_char255_2  as p111_responsible_area,
        c.child_char4000_7 as p111_immediate_action,
        c.child_clob_1     as p111_capa,
        decode(c.child_num_4, 1, 'Yes', 0, 'No',
               null)       as p111_psmf_relevant,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 525
                and lv_numval1 = c.child_num_3
        )                  as p111_status,
        c.child_char255_3  as p111_local_id,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 96
                and lv_numval1 = c.child_num_1
        )                  as p111_category,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 97
                and lv_numval1 = c.child_num_2
        )                  as p111_category_detailed,
        c.child_char4000_1 as p111_description,
        c.child_date_3     as p111_finding_date,
        c.child_char4000_2 as p111_reference,
        decode(c.child_num_5, 1, 'Yes', 0, 'No',
               null)       as p111_psmf_external,
        child_char255_7    as p111_from_previously_listed,
        c.child_char4000_6 as p111_comments,
        c.child_date_1     as p111_deadline,
        c.child_clob_2     as p111_resolution,
        c.child_date_2     as p111_date_actual,
        (
            select
                count(1)
            from
                     gom_process_child sub
                join gom_process_master sub_m on sub_m.master_deactivated = 0
                                                 and sub_m.master_wf_id = 741
                                                 and sub_m.master_id = sub.child_id
                                                 and sub_m.revision = sub.child_revision
            where
                    sub.page_id = 111
                and sub.child_char255_15 = c.child_char255_15
                and sub.child_char255_3 = c.child_char255_3
        )                  as same_issue_count,
        c.child_char255_6  p111_audit_plan_id,
        c.child_date_4     p111_audit_start_date,
        c.child_char255_7  p111_capa_notes,
        c.child_char255_11 as p111_category_freetext,
        c.child_char255_12 as p111_category_detailed_freetext
    from
             gom_process_master gm
        join gom_process_child c on gm.master_id = c.child_id
                                    and nvl(master_deactivated, 0) = 0
    where
            gm.current_revision = 1
        and gm.master_wf_id = 741 -- Findings 
        and c.page_id = 111;

