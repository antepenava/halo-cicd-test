-- liquibase formatted sql
-- changeset HALO:1764329063774 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_page_128_organizations_partners.sql
-- sqlcl_snapshot src/database/halo/views/view_page_128_organizations_partners.sql:null:1a174ba0cc1e41e374ce64b378b3235ef61f5fbf:create

create or replace force editionable view halo.view_page_128_organizations_partners (
    partner_id,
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
    p128_outb_file_prefix,
    p128_product_family,
    products,
    studies,
    organizations
) as
    select
        gm.master_id                                     as partner_id,
        gm.master_title                                  as master_title,
        gm.type                                          as type,
        gm.master_type                                   type_id,
        gm.orgentity                                     as organization,
        gm.master_orgentity_id                           orgentity_id,
        gm.territory                                     as territory,
        gm.process                                       as process,
        gm.wf_name                                       as workflow,
        gm.master_wf_id                                  as wf_id,
        gm.dest_orgentity                                as destination,
        gm.master_orgentity_dest_id                      as master_orgentity_dest_id,
        decode(master_workflow_complete, 1, 'Yes', 'No') as final_approved,
        orgentities_address                              as p128_orgentities_address,
        orgentities_postal                               as p128_orgentities_postal,
        orgentities_city                                 as p128_orgentities_city,
        (
            select
                territory
            from
                view_territories
            where
                territory_id = orgentities_country
        )                                                as p128_orgentities_country,
        orgentities_phone                                as p128_orgentities_phone,
        orgentities_24h                                  as p128_orgentities_24h,
        orgentities_fax                                  as p128_orgentities_fax,
        orgentities_contract_no                          as p128_contract_no,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 94
                and lv_numval1 = agreement_location
        )                                                as p128_contract_location,
        agreement_contract_owner                         as p128_contract_owner_internal,
        agreement_version                                as p128_agreement_version,
        agreement_start_date                             as p128_agreement_start_date,
        agreement_stop_date                              as p128_agreement_stop_date,
        orgentities_agreementdescr                       as p128_orgentities_agreementdescr,
        agreement_appendix_update                        as p128_agreement_appendix_update,
        (
            select
                template_name
            from
                gom_templates
            where
                id = agreement_template
        )                                                as p128_agreement_template,
        agreement_template_version                       as p128_agreement_template_version,
        orgentities_agreementid                          as p128_orgentities_agreementid,
        master_agreement_start_date                      as p128_agreement_master_start_date,
        master_agreement_late_reason                     as p128_agreement_late_description,
        orgentities_eu_obligations                       as p128_orgentities_eu_obligations,
        decode(orgentities_no_agreement, 1, 'Yes', '')   as p128_no_agreement_required,
        orgentities_no_agreement_desc                    as p128_no_agreement_required_desc,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 10
                and lv_numval2 = 83
                and lv_numval1 = orgentities_agreement_owner_ty
        )                                                p128_orgentities_owner_type,
        (
            select
                master_title
            from
                gom_process_master
            where
                    master_id = orgentities_agreement_owner
                and current_revision = 1
        )                                                as p128_orgentities_owner,
        decode(orgentities_rep_destination, 1, 'Yes', 0, 'No',
               null)                                     as p128_rep_destination,
        orgentities_blinded_identifier                   as p128_orgentities_blinded_identifier,
        orgentities_name                                 as p128_orgentities_main_contact,
        orgentities_email                                as p128_orgentities_email,
        orgentities_email_clin                           as p128_orgentities_email_clin,
        orgentities_email_other                          as p128_orgentities_email_other,
        orgentities_other_contacts                       as p128_other_contacts,
        orgentities_url                                  as p128_orgentities_url,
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
                        regexp_substr(orgentities_roles_description, '[^:]+', 1, level)
                    from
                        dual
                    connect by
                        regexp_substr(orgentities_roles_description, '[^:]+', 1, level) is not null
                )
        )                                                as p128_orgentities_roles_description,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 100128
                and lv_numval1 = outb_file_prefix_id
        )                                                as p128_outb_file_prefix,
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
                        regexp_substr(orgentities_product_families, '[^:]+', 1, level)
                    from
                        dual
                    connect by
                        regexp_substr(orgentities_product_families, '[^:]+', 1, level) is not null
                )
        )                                                as p128_product_family,
        products.products,
        studies.studies,
        organizations.organizations
    from
             view_gom_process_master gm
        join gom_orgentities go on go.revision = gm.revision
                                   and go.orgentities_id = gm.master_id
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
        )               organizations on organizations.oxo_orgentity_id = gm.master_id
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
        )               studies on studies.oxs_orgentityid = gm.master_id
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
        )               products on products.gxp_master_id = gm.master_id
                      and products.gxp_revision = gm.revision
    where
            gm.current_revision = 1
        and nvl(gm.master_deactivated, 0) = 0
        and gm.master_wf_id = 1282;

