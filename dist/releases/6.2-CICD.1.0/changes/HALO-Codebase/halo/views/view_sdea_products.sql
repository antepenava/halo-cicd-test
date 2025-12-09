-- liquibase formatted sql
-- changeset HALO:1764329074103 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_sdea_products.sql
-- sqlcl_snapshot src/database/halo/views/view_sdea_products.sql:null:af7d693d55dc92c2148a0c588132a147002c6bed:create

create or replace force editionable view halo.view_sdea_products (
    partners,
    product,
    product_family,
    countries,
    mah,
    orgentities_name,
    orgentities_address,
    orgentities_postal,
    orgentities_city,
    orgentities_phone,
    orgentities_fax,
    orgentities_email,
    databaseholder,
    joint_escalation,
    ccsi_in_place,
    other_contacts,
    partner_id,
    partner_revision,
    concentration,
    formulation,
    concentration_unit,
    product_active_substance
) as
    select
        partners,
        product,
        product_family,
        countries,
        mah,
        orgentities_name,
        orgentities_address,
        orgentities_postal,
        orgentities_city,
        orgentities_phone,
        orgentities_fax,
        orgentities_email,
        databaseholder,
        joint_escalation,
        ccsi_in_place,
        other_contacts,
        partner_id,
        partner_revision,
        concentration,
        formulation,
        concentration_unit,
        active_substance
    from
        (
            select
                vgo.master_title               partners,
                vgo.master_id                  partner_id,
                vgo.revision                   partner_revision,
                op.product,
                op.mah,
                vgo.orgentities_name,
                vgo.orgentities_address,
                vgo.orgentities_postal,
                vgo.orgentities_city,
                vgo.orgentities_phone,
                vgo.orgentities_fax,
                vgo.orgentities_email,
                op.databaseholder,
                op.joint_escalation,
                op.ccsi_in_place,
                vgo.orgentities_other_contacts other_contacts,
                vt.territory                   countries,
                op.product_family,
                gp.concentration,
                gp.formulation,
                gp.concentration_unit,
                gp.active_substance
            from
                     view_gom_orgentities vgo
                join view_orgentity_product_link op
                left join view_territories            vt on instr(':'
                                                       || op.countries
                                                       || ':', ':'
                                                               || vt.territory_id
                                                               || ':') > 0
                join gom_products                gp on gp.product_id = op.product_id
                                        and gp.current_revision = 1 on op.organization_id = vgo.master_id     
             /* Obs: legacy view! */
        );

