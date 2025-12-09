create or replace force editionable view halo.view_organization_product_overview (
    organization,
    type,
    "PRODUCT NAME",
    "PRODUCT TYPE",
    formulation,
    concentration,
    unit,
    family,
    "PRODUCT REVISION",
    "PRODUCT ID"
) as
    select
        go.master_orgentity   organization,
        go.master_type_name   type,
        prod.master_title     as "Product name",
        prod.master_type_name as "Product type",
        gp.formulation        formulation,
        gp.concentration      concentration,
        gp.concentration_unit unit,
        fam.master_title      family,
        prod.revision,
        prod.product_id
    from
             view_gom_orgentities go
        join gom_process_master_x_product gxp
        join view_gom_products       prod
        left join view_gom_process_master fam on fam.master_id = prod.master_parent_id
        left join gom_products            gp on gp.product_id = prod.master_id
                                     and gp.revision = prod.revision on prod.product_id = gxp.gxp_product_id on go.orgentities_id = gxp.gxp_master_id
                                                                                                                and go.revision = gxp.gxp_revision
                                                                                                                ;


-- sqlcl_snapshot {"hash":"870e107395d4fdf6dc7ac21fa443a55157b49b10","type":"VIEW","name":"VIEW_ORGANIZATION_PRODUCT_OVERVIEW","schemaName":"HALO","sxml":""}