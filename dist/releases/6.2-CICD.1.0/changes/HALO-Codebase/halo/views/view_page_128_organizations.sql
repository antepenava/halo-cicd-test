-- liquibase formatted sql
-- changeset HALO:1764329063473 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_page_128_organizations.sql
-- sqlcl_snapshot src/database/halo/views/view_page_128_organizations.sql:null:45aa448d65ca2f9a4db61a8644006338635a4c75:create

create or replace force editionable view halo.view_page_128_organizations (
    master_id,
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
    p128_outb_file_prefix_id,
    p128_product_family,
    products,
    studies,
    organizations,
    c_3_1,
    c_3_2,
    c_3_3_1,
    c_3_3_2,
    c_3_3_3,
    c_3_3_4,
    c_3_3_5,
    c_3_4_1,
    c_3_4_2,
    c_3_4_3,
    c_3_4_4,
    c_3_4_5,
    c_3_4_6,
    c_3_4_7,
    c_3_4_8,
    n_2_r_2,
    n_2_r_3
) as
    select
        gm.master_id                                        as master_id,  -- Split in Agreements and Org forms - kept as one view for backwards compatibility (Novo Nordisk specific REST view)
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
        go.orgentities_address                              as p128_orgentities_address, -- ORG
        go.orgentities_postal                               as p128_orgentities_postal, -- ORG
        go.orgentities_city                                 as p128_orgentities_city, -- ORG
        (
            select
                territory
            from
                view_territories
            where
                territory_id = go.orgentities_country
        )                                                   as p128_orgentities_country, -- ORG
        go.orgentities_phone                                as p128_orgentities_phone, -- ORG
        go.orgentities_24h                                  as p128_orgentities_24h, -- ORG
        go.orgentities_fax                                  as p128_orgentities_fax, -- ORG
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
        go.orgentities_eu_obligations                       as p128_orgentities_eu_obligations,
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
        decode(go.orgentities_rep_destination, 1, 'Yes', 0, 'No',
               null)                                        as p128_rep_destination, -- ORG
        go.orgentities_blinded_identifier                   as p128_orgentities_blinded_identifier,
        go.orgentities_name                                 as p128_orgentities_main_contact, -- ORG
        go.orgentities_email                                as p128_orgentities_email, -- ORG
        go.orgentities_email_clin                           as p128_orgentities_email_clin, -- ORG
        go.orgentities_email_other                          as p128_orgentities_email_other, -- ORG
        go.orgentities_other_contacts                       as p128_other_contacts, -- ORG
        go.orgentities_url                                  as p128_orgentities_url, -- ORG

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
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 100128
                and lv_numval1 = go.outb_file_prefix_id
        )                                                   as p128_outb_file_prefix,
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
        null                                                c_3_1,
        null                                                c_3_2,
        null                                                c_3_3_1,
        null                                                c_3_3_2,
        null                                                c_3_3_3,
        null                                                c_3_3_4,
        null                                                c_3_3_5,
        null                                                c_3_4_1,
        null                                                c_3_4_2,
        null                                                c_3_4_3,
        null                                                c_3_4_4,
        null                                                c_3_4_5,
        null                                                c_3_4_6,
        null                                                c_3_4_7,
        null                                                c_3_4_8,
        null                                                n_2_r_2,
        null                                                n_2_r_3
    from
        view_gom_process_master gm
        left join gom_orgentities         go on go.revision = gm.revision
                                        and go.orgentities_id = gm.master_id
        left join gom_agreements          ag on ag.revision = gm.revision
                                       and ag.master_id = gm.master_id
        left join (
            select
                rtrim((xmlagg(xmlelement(
                    e,
                    o.orgentity,
       '; '
                )).extract('//text()')).getclobval(),
                      ',')                 organizations,
                oxo.oxo_orgentity_id,
                oxo.oxo_orgentity_revision org_revision
            from
                     gom_orgentity_x_orgentity oxo
                join view_orgentities_all o on o.orgentity_id = oxo.oxo_orgentity_linked_id
            group by
                oxo.oxo_orgentity_id,
                oxo.oxo_orgentity_revision
        )                       organizations on organizations.oxo_orgentity_id = gm.master_id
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
        )                       studies on studies.oxs_orgentityid = gm.master_id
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
        )                       products on products.gxp_master_id = gm.master_id
                      and products.gxp_revision = gm.revision
    where
            gm.current_revision = 1
        and nvl(gm.master_deactivated, 0) = 0
        and gm.master_wf_id in ( 83, 1282, 1221 );

