-- liquibase formatted sql
-- changeset HALO:1764329026120 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_agreements_overview.sql
-- sqlcl_snapshot src/database/halo/views/view_agreements_overview.sql:null:4ea2d3ffc98a3d1979ff4d515f49e4f2cef696e8:create

create or replace force editionable view halo.view_agreements_overview (
    agreement_title,
    agreement_master_id,
    agreement_master_revision,
    agreement_organization,
    agreement_type,
    license_partner_master_id,
    license_partner,
    license_partner_type,
    agreement_products,
    agreement_territories,
    agreement_regions,
    agreement_studies,
    agreement_involved_entities,
    p181_role_groups,
    p181_roles,
    p181_agreement_start_date,
    p181_agreement_stop_date_planned,
    p181_agreement_stop_date_actual,
    p181_agreement_id,
    p181_internal_contract_owner,
    p181_agreement_version,
    p181_agreement_description,
    p181_agreement_appendix_update,
    p181_no_sdea_required,
    p181_agreement_owned_by,
    p181_agreement_owner,
    p181_status_business_rel,
    p181_agreement_location,
    p181_agreement_template,
    p181_master_agreement_id,
    p181_master_agreement_start_date,
    p181_sdea_late_reason,
    p181_eu_market_auth
) as
    select
        m.master_title                                         agreement_title,
        m.master_id                                            agreement_master_id,
        m.revision                                             agreement_master_revision,
        vo_m.orgentity                                         agreement_organization,
        vmt_m.type                                             agreement_type,
        m_entity.master_id                                     license_partner_master_id,
        m_entity.master_title                                  license_partner,
        vmt_entity.type                                        license_partner_type,
        (
            select
                listagg(vp.product, '; ') within group(
                order by
                    vp.product
                )
            from
                gom_process_master_x_product oxp,
                view_products                vp
            where
                    oxp.gxp_master_id = m.master_id
                and oxp.gxp_revision = m.revision
                and oxp.gxp_product_id = vp.product_id
        )                                                      agreement_products,
        (
            select
                listagg(vt.territory, '; ') within group(
                order by
                    vt.territory
                )
            from
                gom_process_master_x_territory oxt,
                view_territories               vt
            where
                    oxt.gxt_master_id = m.master_id
                and oxt.gxt_revision = m.revision
                and oxt.gxt_territory_id = vt.territory_id
        )                                                      agreement_territories,
        (
            select
                listagg(distinct vt.region, ', ')
            from
                gom_process_master_x_territory oxt,
                view_territories               vt
            where
                    oxt.gxt_master_id = m.master_id
                and oxt.gxt_revision = m.revision
                and oxt.gxt_territory_id = vt.territory_id
                and vt.region is not null
        )                                                      agreement_regions,
        (
            select
                listagg(vs.study, '; ') within group(
                order by
                    vs.study
                )
            from
                gom_orgentity_x_study oxs,
                view_studies          vs
            where
                    oxs.oxs_orgentityid = m.master_id
                and oxs.org_revision = m.revision
                and oxs.oxs_studyid = vs.study_id
        )                                                      agreement_studies,
--
        (
            select
                listagg(vo.orgentity
                        || '('
                        || nvl(axo.relation, '-')
                        || ')',
                        '; ') within group(
                order by
                    vo.orgentity
                )
            from
                gom_agreement_x_org  axo,
                view_orgentities_all vo
            where
                    axo.agreement_master_id = m.master_id
                and axo.agreement_revision = m.revision
                and axo.orgentity_id = vo.orgentity_id
        )                                                      agreement_involved_entities,
--
        (
            select
                listagg(distinct vsro."ROLE GROUP", '; ') within group(
                order by
                    split_roles.role_id
                )
            from
                (
                    select
                        column_value role_id
                    from
                        table ( apex_string.split(c_181.agreement_roles_description, ':') )
                )                       split_roles,
                view_sdea_role_overview vsro
            where
                split_roles.role_id = vsro."ROLE ID"
        )                                                      p181_role_groups,
        (
            select
                listagg(distinct vsro.role, '; ') within group(
                order by
                    split_roles.role_id
                )
            from
                (
                    select
                        column_value role_id
                    from
                        table ( apex_string.split(c_181.agreement_roles_description, ':') )
                )                       split_roles,
                view_sdea_role_overview vsro
            where
                split_roles.role_id = vsro."ROLE ID"
        )                                                      p181_roles,
        c_181.agreement_start_date                             p181_agreement_start_date,
        c_181.agreement_stop_date                              p181_agreement_stop_date_planned,
        c_181.agreement_stop_date_actual                       p181_agreement_stop_date_actual,
        c_181.agreement_contract_no                            p181_agreement_id,
        c_181.agreement_contract_owner                         p181_internal_contract_owner,
        c_181.agreement_version                                p181_agreement_version,
        c_181.agreement_descr                                  p181_agreement_description,
        c_181.agreement_appendix_update                        p181_agreement_appendix_update,
        decode(c_181.agreement_no_agreement, 1, 'Yes', '')     p181_no_sdea_required,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 10
                and lv_numval2 = 83
                and lv_numval1 = c_181.agreement_owner_type
        )                                                      p181_agreement_owned_by,
        (
            select
                master_title
            from
                gom_process_master
            where
                    master_id = c_181.agreement_owner
                and current_revision = 1
        )                                                      p181_agreement_owner,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 210
                and lv_numval1 = c_181.agreement_status_business_rel
        )                                                      p181_status_business_rel,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 94
                and lv_numval1 = c_181.agreement_location
        )                                                      p181_agreement_location,
        (
            select
                template_name
            from
                gom_templates
            where
                    id = c_181.agreement_template
                and workflow_id = 1221
        )                                                      p181_agreement_template,
        c_181.agreement_id                                     p181_master_agreement_id,
        c_181.master_agreement_start_date                      p181_master_agreement_start_date,
        c_181.master_agreement_late_reason                     p181_sdea_late_reason,
        decode(c_181.agreement_eu_obligations, 1, 'Yes', 'No') p181_eu_market_auth
    from
        gom_process_master   m,
        gom_agreements       c_181,
        view_master_types    vmt_m,
        view_orgentities_all vo_m,
        view_orgentities_all vo,
        gom_process_master   m_entity,
        view_master_types    vmt_entity
    where
            m.master_id = c_181.master_id (+)
        and m.revision = c_181.revision (+)
        and m.master_orgentity_id = vo_m.orgentity_id (+)
        and m.master_type = vmt_m.type_id (+)
        and m.master_wf_id = vmt_m.wf_id (+)
        and m_entity.master_type = vmt_entity.type_id (+)
        and m_entity.master_wf_id = vmt_entity.wf_id (+)
        and c_181.agreement_owner = vo.orgentity_id (+)
        and m.master_parent_id = m_entity.master_id (+)
        and m_entity.current_revision (+) = 1
        and nvl(
            m_entity.master_deactivated(+),
            0
        ) = 0
        and m_entity.master_wf_id (+) = 1282
        and m.current_revision = 1
        and nvl(m.master_deactivated, 0) = 0
        and m.master_wf_id in ( 1221, 1282 )
    order by
        1;

