-- liquibase formatted sql
-- changeset HALO:1764329073727 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_risk_tree.sql
-- sqlcl_snapshot src/database/halo/views/view_risk_tree.sql:null:f121fa0f53db6bc3eed5468c6129a6205de0708a:create

create or replace force editionable view halo.view_risk_tree (
    parent_id,
    id,
    title,
    page_link,
    record_id,
    link_item,
    icon,
    sort_order,
    color
) as
    select
        parent_id,
        id,
        title,
        page_link,
        record_id,
        link_item,
        icon,
        sort_order,
        color
    from
        (  
-- Risk Minimization Strageties (RMS)  

            select
                null                  parent_id,
                to_char(gp.master_id) id,
                gp.master_title       title,
                111                   page_link,
                gp.master_id          record_id,
                'P119_MASTER_ID'      link_item,
                'fa-folder-open-o'    icon,
                0                     sort_order,
                null                  color
            from
                gom_process_master gp
            where
                    gp.current_revision = 1
                and nvl(gp.master_deactivated, 0) = 0
                and gp.master_wf_id = 221
                and gom_master_access(gp.master_id) > 0
            union all  
-- Products  
            select
                to_char(rxp.rxp_rmsid) parent_id,
                rxp.rxp_rmsid
                || '-'
                || gp.product_id       id,
                gp.product             title,
                111                    page_link,
                gp.product_id          record_id,
                'P119_MASTER_ID'       link_item,
                'fa-flask'             icon,
                0                      sort_order,
                null                   color
            from
                     view_products gp
                join gom_rms_x_product rxp on rxp.rxp_productid = gp.product_id
                                              and gom_current_prec_revision(rxp.rxp_rmsid) = rxp.rms_revision
            where
                gom_master_access(gp.product_id) > 0
            union all  
-- Safety concerns / Risks  
            select
                rxr.rxr_rmsid
                || '-'
                || gp.master_product_id parent_id,
                to_char(gp.master_id)   id,
                gp.master_title         title,
                111                     page_link,
                gp.master_id            record_id,
                'P119_MASTER_ID'        link_item,
                'fa-warning'            icon,
                0                       sort_order,
                null                    color
            from
                     gom_process_master gp
                join gom_rms_x_risk rxr on rxr.rxr_riskid = gp.master_id
                                           and rxr.risk_revision = gp.revision
                                           and gom_current_prec_revision(rxr.rxr_rmsid) = rxr.rms_revision
            where
                    gp.current_revision = 1
                and gp.master_wf_id = 281
                and nvl(gp.master_deactivated, 0) = 0
                and gom_master_access(gp.master_id) > 0
            union all  
-- Risk minimization measures (RMM)  
            select
                to_char(rxr.rxr_riskid) parent_id,
                to_char(gp.master_id)   id,
                gp.master_title         title,
                111                     page_link,
                gp.master_id            record_id,
                'P119_MASTER_ID'        link_item,
                'fa-check-square-o'     icon,
                0                       sort_order,
                null                    color
            from
                     gom_process_master gp
                join gom_risk_x_rmm rxr on rxr.rxr_rmmid = gp.master_id
                                           and rxr.rmm_revision = gp.revision
                                           and rxr.risk_revision = gom_current_prec_revision(rxr.rxr_riskid)
                                           and nvl(gp.master_deactivated, 0) = 0
            where
                    gp.current_revision = 1
                and gp.master_wf_id = 182
                and gom_master_access(gp.master_id) > 0
            union all  
-- Risk management documents (RMDs)  
            select
                to_char(rxr.rxr_riskid) parent_id,
                to_char(gp.master_id)   id,
                gp.master_title         title,
                111                     page_link,
                gp.master_id            record_id,
                'P119_MASTER_ID'        link_item,
                'fa-file-o'             icon,
                0                       sort_order,
                null                    color
            from
                     gom_process_master gp
                join gom_rmd_x_risk rxr on rxr.rxr_rmdid = gp.master_id
                                           and rxr.rmd_revision = gp.revision
                                           and gom_current_prec_revision(rxr.rxr_riskid) = rxr.risk_revision
                                           and nvl(gp.master_deactivated, 0) = 0
            where
                    gp.current_revision = 1
                and gp.master_wf_id = 181
                and gom_master_access(gp.master_id) > 0
            union all  
-- Territories (RMD)  
            select
                to_char(gp.master_id)    parent_id,
                to_char(vt.territory_id) id,
                vt.territory             title,
                111                      page_link,
                gp.master_id             record_id,
                'P119_MASTER_ID'         link_item,
                'fa-file-o'              icon,
                0                        sort_order,
                null                     color
            from
                     gom_process_master gp
                join gom_rmd on gom_rmd.revision = gp.revision
                                and gom_rmd.rmd_id = gp.master_id
                join gom_rmd_x_territory rxt
                join view_territories vt on vt.territory_id = rxt.rxt_territoryid on rxt.rxt_rmdid = gom_rmd.rmd_id
                                                                                     and rxt.rmd_revision = gp.revision
            where
                    gp.current_revision = 1
                and gp.master_wf_id = 181
                and nvl(gp.master_deactivated, 0) = 0
                and gom_master_access(gp.master_id) > 0
        );

