-- liquibase formatted sql
-- changeset HALO:1764329065965 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_page_45_programs.sql
-- sqlcl_snapshot src/database/halo/views/view_page_45_programs.sql:null:078423b4ec1f121939b60fd2ece24f71c8e1de2c:create

create or replace force editionable view halo.view_page_45_programs (
    master_id,
    master_title,
    type,
    type_id,
    organization,
    orgentity_id,
    product,
    territory,
    study,
    process,
    workflow,
    wf_id,
    destination,
    master_orgentity_dest_id,
    final_approved,
    p45_status,
    p45_safety_information_probability,
    p45_objective,
    p45_sp_handling_orgentity_type,
    p45_sp_handling_orgentity,
    p45_sp_department,
    p45_twoway,
    p45_administrator,
    p45_sp_global_resp,
    p45_sp_intl_resp,
    p45_primary_contact_email,
    p45_sp_startdate,
    p45_sp_enddate_expected,
    p45_sp_enddate_actual,
    p45_other_parties,
    p45_product_families,
    p45_products
) as
    select
        gm.master_id                                     as master_id,
        gm.master_title                                  as master_title,
        gm.type                                          as type,
        gm.master_type                                   type_id,
        gm.orgentity                                     as organization,
        gm.master_orgentity_id                           orgentity_id,
        gm.product                                       as product,
        gm.territory                                     as territory,
        gm.study                                         as study,
        gm.process                                       as process,
        gm.wf_name                                       as workflow,
        gm.master_wf_id                                  as wf_id,
        gm.dest_orgentity                                as destination,
        gm.master_orgentity_dest_id                      as master_orgentity_dest_id,
        decode(master_workflow_complete, 1, 'Yes', 'No') as final_approved,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 26
                and lv_numval1 = child_num_3
        )                                                as p45_status,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 70
                and lv_numval1 = child_num_9
        )                                                as p45_safety_information_probability,
        child_char4000_1                                 as p45_objective,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 10
                and lv_numval2 = 83
                and lv_numval1 = child_num_8
        )                                                as p45_sp_handling_orgentity_type,
        (
            select
                master_title
            from
                gom_process_master
            where
                    current_revision = 1
                and master_id = child_num_7
        )                                                as p45_sp_handling_orgentity,
        child_char255_20                                 as p45_sp_department,
        decode(child_num_25, 1, 'Yes', 0, 'No',
               null)                                     as p45_twoway,
        child_char255_25                                 as p45_administrator,
        child_char255_21                                 as p45_sp_global_resp,
        child_char255_22                                 as p45_sp_intl_resp,
        child_char255_4                                  as p45_primary_contact_email,
        child_date_1                                     as p45_sp_startdate,
        child_date_2                                     as p45_sp_enddate_expected,
        child_date_3                                     as p45_sp_enddate_actual,
        decode(child_num_21, 1, 'Yes', 0, 'No',
               null)                                     as p45_other_parties,
        (
            select
                listagg(master_title, '; ') within group(
                order by
                    1 asc
                )
            from
                gom_process_master
            where
                    master_wf_id = 841
                and current_revision = 1
                and master_id in (
                    select
                        regexp_substr(child_char4000_2, '[^:]+', 1, level)
                    from
                        dual
                    connect by
                        regexp_substr(child_char4000_2, '[^:]+', 1, level) is not null
                )
        )                                                as p45_product_families,
        (
            select
                listagg(master_title, '; ') within group(
                order by
                    1 asc
                )
            from
                gom_process_master
            where
                    master_wf_id = 721
                and current_revision = 1
                and master_id in (
                    select
                        regexp_substr(child_char4000_3, '[^:]+', 1, level)
                    from
                        dual
                    connect by
                        regexp_substr(child_char4000_3, '[^:]+', 1, level) is not null
                )
        )                                                as p45_products
    from
             view_gom_process_master gm
        join gom_process_child on gm.master_id = child_id
                                  and gm.revision = child_revision
    where
            gm.current_revision = 1
        and gm.master_wf_id = 241
        and page_id = 45;

