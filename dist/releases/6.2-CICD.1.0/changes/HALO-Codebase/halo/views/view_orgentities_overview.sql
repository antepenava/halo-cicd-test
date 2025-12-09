-- liquibase formatted sql
-- changeset HALO:1764329058354 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_orgentities_overview.sql
-- sqlcl_snapshot src/database/halo/views/view_orgentities_overview.sql:null:ea6e62b927c3773a7318eb031365fa3d2fd28e32:create

create or replace force editionable view halo.view_orgentities_overview (
    "Record ID",
    "Title",
    "Record type",
    "Organization (Access)",
    "Territory (Access)",
    "Core process",
    "Workflow",
    "Address",
    "Post#",
    "City",
    "Country",
    "Office phone",
    "24 Hour contact",
    "Fax",
    "Agreement ID (contract no)",
    "Location of contract",
    "Agreement version",
    "Agreement start date",
    "Agreement stop date (expected)",
    "Agreement stop date (actual)",
    "Agreement description",
    "Appendix update",
    "Agreement template",
    "Agreement template version",
    "Master agreement ID",
    "Master agreement start date",
    "If late, then please describe reason",
    "No SDEA required",
    "No SDEA required (rationale)",
    "Agreement owned by",
    "Agreement owner",
    "Reporting destination?",
    "Organizations",
    "Contact details",
    "Mailbox (MARKETED)",
    "Mailbox (CLINICAL)",
    "Mailbox (UNBLINDED)",
    "Other contacts and notes",
    "URL (Organization webpage)",
    "Product group or family",
    "Final approved",
    "Products",
    "Studies",
    "Territories",
    "Internal Contract Owner",
    "Parent ID",
    "Roles",
    "Role group",
    "Created by",
    "Reconciliation required",
    "Contact information",
    "Agreement address",
    "Status of relationship"
) as
    select
        orgs.master_id                                                 as "Record ID",
        orgs.master_title                                              as "Title",
        orgs.type                                                      as "Record type",
        orgs.orgentity                                                 as "Organization (Access)",
        orgs.territory                                                 as "Territory (Access)",
        orgs.process                                                   as "Core process",
        orgs.wf_name                                                   as "Workflow",
        o.orgentities_address                                          as "Address",
        o.orgentities_postal                                           as "Post#",
        o.orgentities_city                                             as "City",   
  
  -- Check
        (
            select
                territory
            from
                view_territories
            where
                territory_id = o.orgentities_country
        )                                                              as "Country",
        o.orgentities_phone                                            as "Office phone",
        o.orgentities_24h                                              as "24 Hour contact",
        o.orgentities_fax                                              as "Fax",
        a.agreement_contract_no                                        as "Agreement ID (contract no)",
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 94
                and lv_numval1 = a.agreement_location
        )                                                              as "Location of contract",
        a.agreement_version                                            as "Agreement version",
        a.agreement_start_date                                         as "Agreement start date",
        a.agreement_stop_date                                          as "Agreement stop date (expected)",
        a.agreement_stop_date_actual                                   as "Agreement stop date (actual)",
        a.agreement_descr                                              as "Agreement description",
        a.agreement_appendix_update                                    as "Appendix update",
        (
            select
                template_name
            from
                gom_templates
            where
                id = a.agreement_template
        )                                                              as "Agreement template",
        a.agreement_template_version                                   as "Agreement template version",
        a.agreement_id                                                 as "Master agreement ID",
        a.master_agreement_start_date                                  as "Master agreement start date",
        a.master_agreement_late_reason                                 as "If late, then please describe reason",
        decode(a.agreement_no_agreement, 1, 'Yes', '')                 as "No SDEA required",
        a.agreement_no_agreement_desc                                  as "No SDEA required (rationale)",
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 10
                and lv_numval2 = 83
                and lv_numval1 = a.agreement_owner_type
        )                                                              as "Agreement owned by",
        (
            select
                master_title
            from
                gom_process_master
            where
                    master_id = a.agreement_owner
                and current_revision = 1
        )                                                              as "Agreement owner",
        decode(o.orgentities_rep_destination, 1, 'Yes', 0, 'No',
               null)                                                   as "Reporting destination?",
        (
            select
                listagg(go.master_title, '; ') within group(
                order by
                    1
                )
            from
                     gom_process_master go
                join gom_orgentity_x_orgentity gox on gox.oxo_orgentity_id = o.orgentities_id
                                                      and gox.oxo_orgentity_revision = o.revision
                                                      and gox.oxo_orgentity_linked_id = go.master_id
                                                      and go.current_revision = 1
                                                      and nvl(go.master_deactivated, 0) = 0
            group by
                o.orgentities_id
        )                                                              as "Organizations",
        o.orgentities_name                                             as "Contact details",
        o.orgentities_email                                            as "Mailbox (MARKETED)",
        o.orgentities_email_clin                                       as "Mailbox (CLINICAL)",
        o.orgentities_email_other                                      as "Mailbox (UNBLINDED)",
        o.orgentities_other_contacts                                   as "Other contacts and notes",
        o.orgentities_url                                              as "URL (Organization webpage)",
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
                        regexp_substr(agreement_product_families, '[^:]+', 1, level)
                    from
                        dual
                    connect by
                        regexp_substr(agreement_product_families, '[^:]+', 1, level) is not null
                )
        )                                                              as "Product group or family",
        decode(orgs.master_workflow_complete, 1, 'Yes', 'No')          as "Final approved",
        products.products                                              "Products",
        studies.studies                                                "Studies",
        territories.territories                                        "Territories",
        a.agreement_contract_owner,
        orgs.master_parent_id,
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
                        regexp_substr(a.agreement_roles_description, '[^:]+', 1, level)
                    from
                        dual
                    connect by
                        regexp_substr(a.agreement_roles_description, '[^:]+', 1, level) is not null
                )
        )                                                              "Roles",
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
                        regexp_substr(a.agreement_roles_description, '[^:]+', 1, level)
                    from
                        dual
                    connect by
                        regexp_substr(a.agreement_roles_description, '[^:]+', 1, level) is not null
                )
        )                                                              "Role group",
        orgs.creator,
        decode(a.orgentities_agreement_reconciliation, 1, 'Yes', null) orgentities_agreement_reconciliation,
        a.agreement_contact_info                                       agreement_contact_info,
        a.agreement_address                                            agreement_address,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 210
                and lv_numval1 = a.agreement_status_business_rel
        )                                                              as agreement_status_business_rel
    from
        view_gom_process_master_incl_approved orgs
        left join (
            select
                listagg((
                    select
                        product
                    from
                        view_products
                    where
                        product_id = gxp_product_id
                ), '; ') within group(
                order by
                    1
                ) products,
                gxp_master_id,
                gxp_revision
            from
                gom_process_master_x_product
            group by
                gxp_master_id,
                gxp_revision
        )                                     products on products.gxp_master_id = orgs.master_id
                      and products.gxp_revision = orgs.revision
        left join (
            select
                listagg((
                    select
                        study
                    from
                        view_studies
                    where
                        study_id = oxs_studyid
                ), '; ') within group(
                order by
                    1
                ) studies,
                oxs_orgentityid,
                org_revision
            from
                gom_orgentity_x_study
            group by
                oxs_orgentityid,
                org_revision
        )                                     studies on studies.oxs_orgentityid = orgs.master_id
                     and studies.org_revision = orgs.revision
        left join (
            select
                listagg((
                    select
                        territory
                    from
                        view_territories
                    where
                        territory_id = gxt_territory_id
                ), '; ') within group(
                order by
                    1
                ) territories,
                gxt_master_id,
                gxt_revision
            from
                gom_process_master_x_territory
            group by
                gxt_master_id,
                gxt_revision
        )                                     territories on territories.gxt_master_id = orgs.master_id
                         and territories.gxt_revision = orgs.revision
        left join gom_orgentities                       o on orgs.master_id = o.orgentities_id
                                       and orgs.revision = o.revision
        left join gom_agreements                        a on orgs.master_id = a.master_id
                                      and orgs.revision = a.revision
    where
        ( orgs.current_revision = 1
          or orgs.master_approved_revision = 1 )
        and nvl(orgs.master_deactivated, 0) = 0
        and ( v('P86_AFFILIATE_FILTER') is null
              or exists (
            select
                1
            from
                view_territories vt
            where
                vt.territory_id in (
                    select
                        gxt_territory_id
                    from
                        gom_process_master_x_territory
                    where
                            gxt_master_id = o.orgentities_id
                        and gxt_revision = o.revision
                )
                and vt.territory_id in (
                    select
                        gxt_territory_id
                    from
                        gom_process_master_x_territory
                    where
                            gxt_master_id = v('P86_AFFILIATE_FILTER')
                        and gxt_revision in (
                            select
                                max(revision)
                            from
                                gom_process_master
                            where
                                master_id = v('P86_AFFILIATE_FILTER')
                        )
                )
        ) );

