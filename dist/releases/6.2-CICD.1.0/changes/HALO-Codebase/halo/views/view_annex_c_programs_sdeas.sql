-- liquibase formatted sql
-- changeset HALO:1764329026764 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_annex_c_programs_sdeas.sql
-- sqlcl_snapshot src/database/halo/views/view_annex_c_programs_sdeas.sql:null:05650213d3e4e47e05ff0fbef82e11b4e1087e04:create

create or replace force editionable view halo.view_annex_c_programs_sdeas (
    "Record ID",
    "Title",
    "Record type",
    "Organization (Access)",
    "Status",
    "Probability for SI",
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
    url,
    "Responsible",
    "Int. Responsible",
    "Address",
    "Post code",
    "City",
    "Country (Address)",
    "Main contact",
    "Master notes",
    "Two-way communcation",
    "Administrator",
    "Created by",
    "Organization ID"
) as
    select
        gm.master_id                                        as "Record ID",
        gm.master_title                                     as "Title",
        (
            select
                type
            from
                view_master_types
            where
                type_id = gm.master_type
        )                                                   as "Record type",
        (
            select
                master_title
            from
                gom_process_master
            where
                    current_revision = 1
                and master_id = gm.master_orgentity_id
        )                                                   "Organization (Access)",
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 26
                and lv_numval1 = child_num_3
        )                                                   as "Status",
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 70
                and child_num_9 = lv_numval1
        )                                                   as "Probability for safety information",
        child_char4000_1                                    as "Main objective",
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 10
                and lv_numval2 = 83
                and lv_numval1 = child_num_8
        )                                                   as "Owned by",
        (
            select
                master_title
            from
                gom_process_master
            where
                    current_revision = 1
                and master_id = child_num_7
        )                                                   as "Owner",
        child_char255_4                                     as "Contact email",
        decode(child_num_21, 1, 'Yes', 0, 'No',
               null)                                        as "External party involved?",
        child_date_1                                        as "Stat date",
        child_date_2                                        as "Expected end date",
        child_date_3                                        as "Actual end date",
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
        )                                                   as "Product groups",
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
        )                                                   as "Products",
        (
            select
                territories vt
            from
                view_master_territories vt
            where
                    vt.master_id = gm.master_id
                and vt.revision = gm.revision
        )                                                   "Countries",
        decode(gm.master_workflow_complete, 1, 'Yes', 'No') as "Final approved",
        null                                                as "Active Substance",
        null                                                "External parties",
        gm.master_url                                       url,
        child_char255_21                                    "Responsible",
        child_char255_22                                    "Int. Responsible",
        null                                                as "Address",
        null                                                as "Postal code",
        null                                                as "City",
        null                                                "Country (Address)",
        child_char255_4                                     "Main contact",
        gm.master_notes                                     "Master notes",
        decode(child_num_25, 1, 'Yes', 0, 'No',
               null)                                        "Two-way communcation",
        child_char255_25                                    "Administrator",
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
        )                                                   creator,
        gm.master_orgentity_id                              "Organization ID"
    from
             gom_process_child
        join gom_process_master gm
        left join gom_process_master gm_owner on gm_owner.master_id = gm.master_orgentity_id
                                                 and ( gm_owner.current_revision = 1 )
                                                 and nvl(gm_owner.master_deactivated, 0) = 0 on gm.master_id = child_id
                                                                                                and gm.revision = child_revision
                                                                                                and nvl(gm.master_deactivated, 0) = 0
                                                                                                and ( gm.current_revision = 1 )
                                                                                                and gm.master_wf_id = 241 -- Programs 
-- ### Enable to include external parties and their roles ### 
/* LEFT JOIN 
  GOM_PROCESS_CROSSREF CROSS 
      LEFT JOIN VIEW_ORGENTITIES VO  
        LEFT JOIN GOM_ORGENTITIES GO ON GO.ORGENTITIES_ID = VO.ORGENTITY_ID AND GO.CURRENT_REVISION = 1 -- SDEA 
      ON VO.ORGENTITY_ID = CROSS.ORGENTITY_LIST 
  ON cross.master_id = gm.master_id AND cross.master_revision = gm.revision and cross.page_id = 45 
  */
    where  
  -- ## Enable to apply access filters 
  -- AND GOM_MASTER_ACCESS(child_id) > 0 
        gom_process_child.page_id = 45;

