-- liquibase formatted sql
-- changeset HALO:1764329026488 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_annex_c_programs.sql
-- sqlcl_snapshot src/database/halo/views/view_annex_c_programs.sql:null:d2d1d613c939af703d690f3a108e5f00a7324371:create

create or replace force editionable view halo.view_annex_c_programs (
    "Record ID",
    "Title",
    "Record type",
    "Organization (Access)",
    "Status",
    "Probability for safety information",
    "Main objective",
    "Owned by",
    "Owner",
    "Contact email",
    "External party involved?",
    "Start date",
    "Expected end date",
    "Actual end date",
    "Product groups",
    "Products",
    "Countries",
    "Final approved",
    "Active Substance",
    "External parties",
    "SDEAs",
    url,
    "External party ID",
    "SDEA ID",
    "Created by",
    "Organization ID",
    "Department"
) as
    select
        gm.master_id                                     as "Record ID",
        gm.master_title                                  as "Title",
        (
            select
                type
            from
                view_master_types
            where
                type_id = gm.master_type
        )                                                as "Record type",
        (
            select
                master_title
            from
                gom_process_master
            where
                    current_revision = 1
                and master_id = gm.master_orgentity_id
        )                                                "Organization (Access)",
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 26
                and lv_numval1 = child_num_3
        )                                                as "Status",
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 70
                and child_num_9 = lv_numval1
        )                                                as "Probability for safety information",
        child_char4000_1                                 as "Main objective",
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 10
                and lv_numval2 = 83
                and lv_numval1 = child_num_8
        )                                                as "Owned by",
        (
            select
                master_title
            from
                gom_process_master
            where
                    current_revision = 1
                and master_id = child_num_7
        )                                                as "Owner",
        child_char255_4                                  as "Contact email",
        decode(child_num_21, 1, 'Yes', 0, 'No',
               null)                                     as "External party involved?",
        child_date_1                                     as "Stat date",
        child_date_2                                     as "Expected end date",
        child_date_3                                     as "Actual end date",
        (
            select
                listagg(family, '; ') within group(
                order by
                    1 asc
                )
            from
                view_product_families
            where
                family_id in (
                    select
                        regexp_substr(child_char4000_2, '[^:]+', 1, level)
                    from
                        dual
                    connect by
                        regexp_substr(child_char4000_2, '[^:]+', 1, level) is not null
                )
        )                                                as "Product groups",
        (
            select
                listagg(product, '; ') within group(
                order by
                    1 asc
                )
            from
                view_products
            where
                product_id in (
                    select
                        regexp_substr(child_char4000_3, '[^:]+', 1, level)
                    from
                        dual
                    connect by
                        regexp_substr(child_char4000_3, '[^:]+', 1, level) is not null
                )
        )                                                as "Products",
        (
            select
                territories vt
            from
                view_master_territories vt
            where
                    vt.master_id = gm.master_id
                and vt.revision = gm.revision
        )                                                "Countries",
        decode(master_workflow_complete, 1, 'Yes', 'No') as "Final approved",
        null                                             as "Active Substance",
        cross.partners                                   "External parties",
        cross.sdeas                                      "SDEAs",
        gm.master_url                                    url,
        cross.partner_id                                 "External party ID",
        cross.sdea_id                                    "SDEAs ID",
        (
            select
                wf_task_instance_login_user_id
            from
                gom_wf_task_instance
            where
                wf_task_instance_id in ( (
                    select
                        min(wf_task_instance_id)
                    from
                        gom_wf_task_instance
                    where
                            process_record_revision = gm.revision
                        and wf_task_processrecordid = gm.master_id
                ) )
        )                                                creator,
        master_orgentity_id                              "Organization ID",
        child_char255_20                                 as "Department"
    from
             gom_process_child
        join gom_process_master gm on gm.master_id = child_id
                                      and gm.revision = child_revision
                                      and nvl(gm.master_deactivated, 0) = 0
                                      and ( gm.current_revision = 1 )
                                      and gm.master_wf_id = 241 -- Programs  
    -- ### Enable to include external parties and their roles ###  
        left join (
            select
                master_id,
                master_revision,
                listagg((
                    select
                        master_title
                    from
                        view_orgentities_sdea
                    where
                        master_id = orgentity_list
                ), '; ') within group(
                order by
                    1 asc
                ) sdeas,
                listagg((
                    select
                        master_parent_title
                    from
                        view_orgentities_sdea
                    where
                        master_id = orgentity_list
                ), '; ') within group(
                order by
                    1 asc
                ) partners,
                listagg((
                    select
                        prefix.wf_recordprefix
                        || '-'
                        || master_id
                    from
                        view_orgentities_sdea
                        left join(
                            select
                                wf_recordprefix, wf_id
                            from
                                gom_wf
                        ) prefix on prefix.wf_id = 1221
                    where
                        master_id = orgentity_list
                ), '; ') within group(
                order by
                    1 asc
                ) sdea_id,
                listagg((
                    select
                        prefix.wf_recordprefix
                        || '-'
                        || master_parent_id
                    from
                        view_orgentities_sdea
                        left join(
                            select
                                wf_recordprefix, wf_id
                            from
                                gom_wf
                        ) prefix on prefix.wf_id = view_orgentities_sdea.master_parent_wf_id
                    where
                        master_id = orgentity_list
                ), '; ') within group(
                order by
                    1 asc
                ) partner_id
            from
                gom_process_crossref
            group by
                master_id,
                master_revision
        )                  cross on cross.master_id = gm.master_id
                   and cross.master_revision = gm.revision
    where   
    -- ## Enable to apply access filters  
    -- AND GOM_MASTER_ACCESS(child_id) > 0  
        page_id = 45;

