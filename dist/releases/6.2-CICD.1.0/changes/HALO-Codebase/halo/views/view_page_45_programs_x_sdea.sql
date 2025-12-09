-- liquibase formatted sql
-- changeset HALO:1764329066056 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_page_45_programs_x_sdea.sql
-- sqlcl_snapshot src/database/halo/views/view_page_45_programs_x_sdea.sql:null:1e3246218f7aae8b4769f565d125b2f1dda64771:create

create or replace force editionable view halo.view_page_45_programs_x_sdea (
    page_45_program_master_id,
    partner_id,
    partner,
    sdea_id,
    sdea,
    sdea_roles,
    contract_no
) as
    select
        x.master_id                                as page_45_program_master_id,
        gom_get_parent_record_id(x.orgentity_list) partner_id,
        (
            select
                v.orgentity
            from
                view_orgentities_all v
            where
                v.orgentity_id = gom_get_parent_record_id(x.orgentity_list)
        )                                          as partner,
        x.orgentity_list                           as sdea_id,
        (
            select
                v.orgentity
            from
                view_orgentities_all v
            where
                v.orgentity_id = x.orgentity_list
        )                                          as sdea,
        (
            select
                listagg(lv_charval1, '; ') within group(
                order by
                    1 asc
                )
            from
                gom_lv
            where
                    lv_refid = 95
                and lv_numval1 in (
                    select
                        regexp_substr(x.custom_1, '[^:]+', 1, level)
                    from
                        dual
                    connect by
                        regexp_substr(x.custom_1, '[^:]+', 1, level) is not null
                )
        )                                          as sdea_roles,
        (
            select
                go.orgentities_contract_no
            from
                gom_orgentities go
            where
                    go.orgentities_id = x.orgentity_list
                and go.current_revision = 1
        )                                          as contract_no
    from
             gom_process_crossref x
        join gom_process_master gm on gm.master_id = x.master_id
                                      and gm.revision = x.master_revision
                                      and gm.master_wf_id = 241
                                      and gm.current_revision = 1
                                      and gm.master_deactivated != 1
    where
        x.page_id = 45;

