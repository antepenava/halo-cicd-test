-- liquibase formatted sql
-- changeset HALO:1764329050462 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_findings_overview.sql
-- sqlcl_snapshot src/database/halo/views/view_findings_overview.sql:null:985dc85d9ba4cb230b82f55ee169cc16042d98d2:create

create or replace force editionable view halo.view_findings_overview (
    master_id,
    master_title,
    type,
    auditee_type,
    auditee_id,
    auditee,
    audit_type,
    audit_date,
    audit_end_date,
    audit_report_date,
    audit_report_date_quarter,
    audit_report_date_year,
    audit_report_date_month,
    finding_id,
    finding_title,
    finding_type,
    audit_category,
    audit_detail_category,
    finding_date,
    finding_date_quarter,
    finding_date_year,
    find_start_date,
    finding_start_date_quarter,
    finding_start_date_year
) as
    select
        gm.master_id,
        gm.master_title,
        gm.type,
        (
            select
                type
            from
                view_master_types
            where
                type_id in (
                    select
                        master_type
                    from
                        gom_process_master
                    where
                            master_id = c.child_num_2
                        and current_revision = 1
                        and nvl(master_deactivated, 0) = 0
                )
        )                                              auditee_type,
        c.child_num_2                                  auditee_id,
        (
            select
                master_title
            from
                gom_process_master
            where
                    current_revision = 1
                and nvl(master_deactivated, 0) = 0
                and master_id = c.child_num_2
        )                                              auditee,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 99
                and lv_numval1 = c.child_num_1
        )                                              audit_type,
        c.child_date_1                                 audit_date,
        c.child_date_5                                 as audit_end_date,
        c.child_date_2                                 as audit_report_date,
        to_char(c.child_date_2, 'YYYY [Q]')            audit_report_date_quarter,
        to_char(c.child_date_2, 'YYYY')                audit_report_date_year,
        to_char(c.child_date_2, 'YYYY-MM')             audit_report_date_month, 
    /* FINDINGS */
        find.master_id                                 finding_id,
        find.master_title                              finding_title,
        find.type                                      finding_type,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 96
                and lv_numval1 = find_details.child_num_1
        )                                              audit_category,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 97
                and lv_numval1 = find_details.child_num_2
        )                                              audit_detail_category,
        find_details.child_date_3                      as finding_date,
        to_char(find_details.child_date_3, 'YYYY [Q]') finding_date_quarter,
        to_char(find_details.child_date_3, 'YYYY')     finding_date_year,
        find_details.child_date_4                      find_start_date,
        to_char(find_details.child_date_4, 'YYYY [Q]') finding_start_date_quarter,
        to_char(find_details.child_date_4, 'YYYY')     finding_start_date_year
    from
        view_gom_process_master gm
        left join gom_process_child       c on gm.master_id = c.child_id
                                         and gm.revision = c.child_revision
        left join view_gom_process_master find
        left join gom_process_child       find_details on find_details.child_id = find.master_id
                                                    and find_details.child_revision = find.revision
                                                    and find_details.page_id = 111 on find.master_parent_id = gm.master_id
                                                                                      and find.current_revision = 1
                                                                                      and nvl(find.master_deactivated, 0) = 0
    where
            gm.current_revision = 1
        and nvl(gm.master_deactivated, 0) = 0
        and c.page_id = 42;

