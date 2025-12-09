-- liquibase formatted sql
-- changeset HALO:1764329064068 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_page_128_organizations_sdeas.sql
-- sqlcl_snapshot src/database/halo/views/view_page_128_organizations_sdeas.sql:null:706e2ce6a18b9d5e5b9350ec6ceeb9e8eff7739e:create

create or replace force editionable view halo.view_page_128_organizations_sdeas (
    sdea_id,
    master_title,
    type,
    type_id,
    organization,
    orgentity_id,
    territory,
    process,
    workflow,
    wf_id,
    destination,
    master_orgentity_dest_id,
    final_approved,
    p128_orgentities_address,
    p128_orgentities_postal,
    p128_orgentities_city,
    p128_orgentities_country,
    p128_orgentities_phone,
    p128_orgentities_24h,
    p128_orgentities_fax,
    p128_contract_no,
    p128_contract_location,
    p128_contract_owner_internal,
    p128_agreement_version,
    p128_agreement_start_date,
    p128_agreement_stop_date,
    p128_orgentities_agreementdescr,
    p128_agreement_appendix_update,
    p128_agreement_template,
    p128_agreement_template_version,
    p128_orgentities_agreementid,
    p128_agreement_master_start_date,
    p128_agreement_late_description,
    p128_orgentities_eu_obligations,
    p128_no_agreement_required,
    p128_no_agreement_required_desc,
    p128_orgentities_owner_type,
    p128_orgentities_owner,
    p128_rep_destination,
    p128_orgentities_blinded_identifier,
    p128_orgentities_main_contact,
    p128_orgentities_email,
    p128_orgentities_email_clin,
    p128_orgentities_email_other,
    p128_other_contacts,
    p128_orgentities_url,
    p128_orgentities_roles_description,
    p128_product_family,
    products,
    studies,
    organizations,
    p128_orgentities_product_description,
    p128_orgentities_agreement_confirmed,
    p128_orgentities_agreement_reconciliation,
    p128_agreement_stop_date_actual
) as
    select
        gm.master_id                                        as master_id,
        gm.master_title                                     as master_title,
        gm.type                                             as type,
        gm.master_type                                      type_id,
        gm.orgentity                                        as organization,
        gm.master_orgentity_id                              orgentity_id,
        gm.territory                                        as territory,
        gm.process                                          as process,
        gm.wf_name                                          as workflow,
        gm.master_wf_id                                     as wf_id,
        gm.dest_orgentity                                   as destination,
        gm.master_orgentity_dest_id                         as master_orgentity_dest_id,
        decode(gm.master_workflow_complete, 1, 'Yes', 'No') as final_approved,
        ag.agreement_address                                as p128_orgentities_address,
        null                                                as p128_orgentities_postal, -- ORG ONLY ATTRIBUTES KEPT FOR BACKWARDS COMPATIBILITY (NOVO NORDISK SPECIFIC VIEW)
        null                                                as p128_orgentities_city, -- ORG ONLY
        null                                                as p128_orgentities_country, -- ORG ONLY
        null                                                as p128_orgentities_phone, -- ORG ONLY
        null                                                as p128_orgentities_24h, -- ORG ONLY
        null                                                as p128_orgentities_fax, -- ORG ONLY
        ag.agreement_contract_no                            as p128_contract_no,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 94
                and lv_numval1 = ag.agreement_location
        )                                                   as p128_contract_location,
        ag.agreement_contract_owner                         as p128_contract_owner_internal,
        ag.agreement_version                                as p128_agreement_version,
        ag.agreement_start_date                             as p128_agreement_start_date,
        ag.agreement_stop_date_actual                       as p128_agreement_stop_date,
        ag.agreement_descr                                  as p128_orgentities_agreementdescr,
        ag.agreement_appendix_update                        as p128_agreement_appendix_update,
        (
            select
                template_name
            from
                gom_templates
            where
                id = ag.agreement_template
        )                                                   as p128_agreement_template,
        ag.agreement_template_version                       as p128_agreement_template_version,
        ag.agreement_id                                     as p128_orgentities_agreementid,
        ag.master_agreement_start_date                      as p128_agreement_master_start_date,
        ag.master_agreement_late_reason                     as p128_agreement_late_description,
        null                                                as p128_orgentities_eu_obligations, -- ORG ONLY
        decode(ag.agreement_no_agreement, 1, 'Yes', '')     as p128_no_agreement_required,
        ag.agreement_no_agreement_desc                      as p128_no_agreement_required_desc,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 10
                and lv_numval2 = 83
                and lv_numval1 = ag.agreement_owner_type
        )                                                   p128_orgentities_owner_type,
        (
            select
                master_title
            from
                gom_process_master
            where
                    master_id = ag.agreement_owner
                and current_revision = 1
        )                                                   as p128_orgentities_owner,
        null                                                as p128_rep_destination, -- ORG ONLY
        null                                                as p128_orgentities_blinded_identifier,
        ag.agreement_contact_info                           as p128_orgentities_main_contact,
        null                                                as p128_orgentities_email, -- ORG ONLY
        null                                                as p128_orgentities_email_clin, -- ORG ONLY
        null                                                as p128_orgentities_email_other, -- ORG ONLY
        null                                                as p128_other_contacts, -- ORG ONLY
        null                                                as p128_orgentities_url, -- ORG ONLY

        (
            select
                listagg(role.lv_charval1
                        || decode(rolegroup.lv_charval1, null, null, ' ('
                                                                     || rolegroup.lv_charval1
                                                                     || ')'),
                        '; ') within group(
                order by
                    1 asc
                )
            from
                gom_lv role
                left join (
                    select
                        lv_charval1,
                        lv_numval1
                    from
                        gom_lv
                    where
                        lv_refid = 69
                )      rolegroup on rolegroup.lv_numval1 = role.lv_numval2
            where
                    role.lv_refid = 95
                and role.lv_numval1 in (
                    select
                        regexp_substr(ag.agreement_roles_description, '[^:]+', 1, level)
                    from
                        dual
                    connect by
                        regexp_substr(ag.agreement_roles_description, '[^:]+', 1, level) is not null
                )
        )                                                   as p128_orgentities_roles_description,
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
                        regexp_substr(ag.agreement_product_families, '[^:]+', 1, level)
                    from
                        dual
                    connect by
                        regexp_substr(ag.agreement_product_families, '[^:]+', 1, level) is not null
                )
        )                                                   as p128_product_family,
        products.products,
        studies.studies,
        organizations.organizations,
        ag.agreement_product_description,
        null,
        ag.orgentities_agreement_reconciliation,
        ag.agreement_stop_date_actual                       as p128_agreement_stop_date_actual
    from
             view_gom_process_master gm
        join gom_agreements ag on ag.revision = gm.revision
                                  and ag.master_id = gm.master_id
        left join (
            select
                listagg(o.orgentity, '; ') organizations,
                oxo.oxo_orgentity_id,
                oxo.oxo_orgentity_revision org_revision
            from
                     gom_orgentity_x_orgentity oxo
                join view_orgentities_all o on o.orgentity_id = oxo.oxo_orgentity_linked_id
            group by
                oxo.oxo_orgentity_id,
                oxo.oxo_orgentity_revision
        )              organizations on organizations.oxo_orgentity_id = gm.master_id
                           and organizations.org_revision = gm.revision
        left join (
            select
                listagg(vs.study, '; ') studies,
                oxs.oxs_orgentityid,
                oxs.org_revision        org_revision
            from
                     gom_orgentity_x_study oxs
                join view_studies vs on vs.study_id = oxs.oxs_studyid
            group by
                oxs.oxs_orgentityid,
                oxs.org_revision
        )              studies on studies.oxs_orgentityid = gm.master_id
                     and studies.org_revision = gm.revision
        left join (
            select
                listagg(vp.product, '; ') products,
                oxp.gxp_master_id,
                oxp.gxp_revision          gxp_revision
            from
                     gom_process_master_x_product oxp
                join view_products vp on vp.product_id = oxp.gxp_product_id
            group by
                oxp.gxp_master_id,
                oxp.gxp_revision
        )              products on products.gxp_master_id = gm.master_id
                      and products.gxp_revision = gm.revision
    where
            gm.current_revision = 1
        and nvl(gm.master_deactivated, 0) = 0
        and gm.master_wf_id = 1221;

