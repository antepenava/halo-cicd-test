-- liquibase formatted sql
-- changeset HALO:1764329058776 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_orgentity_product_link.sql
-- sqlcl_snapshot src/database/halo/views/view_orgentity_product_link.sql:null:e35a8d26a2513bb5c3b04b8e014af0eec2ccd80c:create

create or replace force editionable view halo.view_orgentity_product_link (
    product_id,
    product,
    organization_id,
    orgentity,
    mah,
    databaseholder,
    joint_escalation,
    ccsi_in_place,
    countries,
    product_family
) as
    select
        gmp.master_id    product_id,
        gmp.master_title product,
        gx.gxp_master_id organization_id,
        org.master_title orgentity,
        gx.mah,
        (
            select
                orgentity
            from
                view_orgentities
            where
                orgentity_id = gx.databaseholder
        )                databaseholder,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 47
                and lv_numval1 = gx.joint_escalation
        )                joint_escalation,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 48
                and lv_numval1 = gx.ccsi_in_place
        )                ccsi_in_place,
        gx.countries,
        family.master_title
    from
        gom_process_master           gmp
        left join gom_process_master           family on family.master_id = gmp.master_parent_id
                                               and family.current_revision = 1
                                               and nvl(family.master_deactivated, 0) = 0
        join gom_process_master_x_product gx on gxp_product_id = gmp.master_id
        join gom_process_master           org on org.master_wf_id in ( 83, 1221, 1282 )
                                       and org.current_revision = 1
                                       and org.master_id = gx.gxp_master_id
                                       and gx.gxp_revision = org.revision
    where
            gmp.current_revision = 1
        and nvl(gmp.master_deactivated, 0) = 0
        and gmp.master_wf_id in ( 721, 1701 );

