-- liquibase formatted sql
-- changeset HALO:1764329012239 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\gom_dsur_summary_main_tst.sql
-- sqlcl_snapshot src/database/halo/views/gom_dsur_summary_main_tst.sql:null:d9a06219ff353176e5bb7cf1b6d20057370624ba:create

create or replace force editionable view halo."GOM_DSUR_SUMMARY_MAIN_tst" (
    soc,
    pt,
    product,
    imp,
    placebo,
    comparator,
    blinded,
    susar
) as
    select
        incident_event_meddra_soc_d                                                      as soc,
        incident_event_meddra_pt_d                                                       as pt,
        decode(incident_drug_blinding_status, 'Yes', 'Blinded', 'Unblinded')--"G_K_2_5_PRODUCT") 
                     as "Product",
        decode(incident_drug_blinding_status,
               'Yes',
               0,
               gom_check_multi_val_lov(dsur_conf.child_char4000_2, incident_product_id)) as imp,
        decode(incident_drug_blinding_status,
               'Yes',
               0,
               gom_check_multi_val_lov(dsur_conf.child_char4000_3, incident_product_id)) as placebo,
        decode(incident_drug_blinding_status,
               'Yes',
               0,
               gom_check_multi_val_lov(dsur_conf.child_char4000_4, incident_product_id)) as comparator,
        decode(incident_drug_blinding_status, 'Yes', 1, 0)                               as blinded,
--                           , case 
--                                       when "G_K_9_I_EVENT_LISTEDNESS"                           = 'Unlisted' 
--                                                 and ("G_K_9_I_2_R_3_EU_CAUSALITY"                   = 1 or "G_K_9_I_2_R_3_EU_CAUSALITY" = 1) 
--                                                 and "E_I_3_2_EVENT_SERIOUSNESS" is not null 
--                                                 then 1 
--                             end 
        susar_d                                                                          as susar
    from 
--                             VIEW_PAGE_1002_DSUR_LINE_LISTING 
--        view_page_1002_dsur_line_listing_test
        icsr_event_product_line
                             /* Get configuration from current record */
        left join gom_process_child dsur_conf on dsur_conf.child_current_revision = 1
                                                 and dsur_conf.page_id = 143
                                                 and dsur_conf.child_id = v('P119_MASTER_ID');

