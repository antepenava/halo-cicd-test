-- liquibase formatted sql
-- changeset HALO:1764329072234 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_psmf_annex_b_parties.sql
-- sqlcl_snapshot src/database/halo/views/view_psmf_annex_b_parties.sql:null:5c7c839fc49917c9ea22e1adb6b1f1bfd686ec4b:create

create or replace force editionable view halo.view_psmf_annex_b_parties (
    master_type,
    "Record ID",
    "Organization",
    "Agreement",
    "External party",
    "Type",
    "Countries",
    "Product group(s)",
    "Product(s)",
    "Role(s)",
    "Role group",
    "Contract ref. and location",
    "Agreement owned by",
    "Agreement owner",
    "Latest program end date",
    "No. of programs",
    "Active substance",
    "Agreement description",
    "Agreement start",
    "Agreement stop date expected",
    "Agreement stop date actual",
    "Agreement version",
    "Agreement No",
    "Created by",
    "Final approved",
    "Contact information",
    "Agreement address",
    "Status of business relationship"
) as
    select distinct
        gm.master_type,
        gm.master_id                                        "Record ID",
        gm.orgentity                                        "Organization",
        gm.master_title                                     "Agreement",
        (
            select
                master_title
            from
                gom_process_master
            where
                    current_revision = 1
                and master_id = gm.master_parent_id
        )                                                   "External party",
        gm.type                                             "Type",
        terr.territory                                      "Countries",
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
                        regexp_substr(ag.agreement_product_families, '[^:]+', 1, level)
                    from
                        dual
                    connect by
                        regexp_substr(ag.agreement_product_families, '[^:]+', 1, level) is not null
                )
        )                                                   as "Product groups",
        prod.product                                        "Product(s)",
        (
            select
                listagg(role, '; ') within group(
                order by
                    1 asc
                )
            from
                view_sdea_role_overview
            where
                "ROLE ID" in (
                    select
                        regexp_substr(ag.agreement_roles_description, '[^:]+', 1, level)
                    from
                        dual
                    connect by
                        regexp_substr(ag.agreement_roles_description, '[^:]+', 1, level) is not null
                )
        )                                                   "Role(s)",
        (
            select
                listagg("ROLE GROUP", '; ') within group(
                order by
                    1 asc
                )
            from
                view_sdea_role_overview
            where
                "ROLE ID" in (
                    select
                        regexp_substr(ag.agreement_roles_description, '[^:]+', 1, level)
                    from
                        dual
                    connect by
                        regexp_substr(ag.agreement_roles_description, '[^:]+', 1, level) is not null
                )
        )                                                   "Role group",
        ag.agreement_contract_no
        || ' ('
        || (
            select
                nvl(lv_charval1, 'Not specified')
            from
                gom_lv
            where
                    lv_refid = 94
                and lv_numval1 = ag.agreement_location
        )
        || ')'                                              as "Contract ref. and location",
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 10
                and lv_numval2 = 83
                and lv_numval1 = ag.agreement_owner_type
        )                                                   "Agreement owned by",
        (
            select
                master_title
            from
                gom_process_master
            where
                    master_id = ag.agreement_owner
                and nvl(master_deactivated, 0) = 0
                and current_revision = 1
        )                                                   "Agreement owner",
        (
            select
                "Actual end date"
            from
                (
                    select
                        "Actual end date"
                    from
                        view_external_parties_in_programs
                    where
                        "Partner Record ID" = gm.master_id
                    order by
                        "Actual end date" desc nulls first
                )
            where
                rownum = 1
        )                                                   as "Latest program end date",
        (
            select
                count(1)
            from
                view_external_parties_in_programs
            where
                "Partner Record ID" = gm.master_id
        )                                                   as "No. of programs",
        gom_get_distinct_values(prod.substance, ';')        "Active substance",
        ag.agreement_descr                                  "Agreement description",
        ag.agreement_start_date                             "Agreement start",
        ag.agreement_stop_date                              "Agreement stop date expected",
        ag.agreement_stop_date_actual                       "Agreement stop date actual",
        ag.agreement_version                                "Agreement version",
        ag.agreement_contract_no                            "Agreement No",
        gm.creator,
        decode(gm.master_approved_revision, 1, 'Yes', 'No') "Final approved",
        ag.agreement_contact_info                           agreement_contact_info,
        ag.agreement_address                                agreement_address,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 210
                and lv_numval1 = ag.agreement_status_business_rel
        )                                                   as agreement_status_business_rel
    from
        view_gom_process_master gm
        left join gom_orgentities         go on gm.master_id = go.orgentities_id
                                        and go.revision = gm.revision
        left join gom_agreements          ag on gm.master_id = ag.master_id
                                       and gm.revision = ag.revision
        left join (
            select
                gxt.gxt_master_id,
                gxt.gxt_revision,
                listagg(terr.territory, '; ') within group(
                order by
                    1
                ) territory
            from
                gom_process_master_x_territory gxt
                left join view_territories               terr on terr.territory_id = gxt.gxt_territory_id
            group by
                gxt.gxt_master_id,
                gxt.gxt_revision
        )                       terr on terr.gxt_master_id = gm.master_id
                  and terr.gxt_revision = gm.revision
        left join (
            select
                oxp.gxp_master_id,
                oxp.gxp_revision,
                listagg(prod.master_title, '; ') within group(
                order by
                    1
                ) product,
                listagg(prod.active_substance, '; ') within group(
                order by
                    1
                ) substance
            from
                gom_process_master_x_product oxp
                left join view_gom_products            prod on prod.product_id = oxp.gxp_product_id
            group by
                oxp.gxp_master_id,
                oxp.gxp_revision
        )                       prod on prod.gxp_master_id = gm.master_id
                  and prod.gxp_revision = gm.revision
    where
        ( gm.current_revision = 1 )
        and nvl(gm.master_deactivated, 0) = 0
        and gm.master_wf_id in ( 1221, 1282 );

