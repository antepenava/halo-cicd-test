-- liquibase formatted sql
-- changeset HALO:1764329012137 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\gom_dsur_summary_main.sql
-- sqlcl_snapshot src/database/halo/views/gom_dsur_summary_main.sql:null:be46093b6ee187dccf6db84675597a3482f9327b:create

create or replace force editionable view halo.gom_dsur_summary_main (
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
        e_i_2_1b_event_soc,
        e_i_2_1b_event_pt                                                       as pt,
        decode(g_k_2_5_blinded, 'Yes', 'Blinded', g_k_2_5_product)              as "Product",
        decode(g_k_2_5_blinded,
               'Yes',
               0,
               gom_check_multi_val_lov(dsur_conf.child_char4000_2, product_id)) as imp,
        decode(g_k_2_5_blinded,
               'Yes',
               0,
               gom_check_multi_val_lov(dsur_conf.child_char4000_3, product_id)) as placebo,
        decode(g_k_2_5_blinded,
               'Yes',
               0,
               gom_check_multi_val_lov(dsur_conf.child_char4000_4, product_id)) as comparator,
        decode(g_k_2_5_blinded, 'Yes', 1, 0)                                    as blinded,
        case
            when g_k_9_i_event_listedness = 'Unlisted'
                 and ( g_k_9_i_2_r_3_eu_causality = 1
                       or g_k_9_i_2_r_3_eu_causality = 1 )
                 and e_i_3_2_event_seriousness is not null then
                1
        end                                                                     susar
    from
        view_page_1002_dsur_line_listing 
                             /* Get configuration from current record */
        left join gom_process_child dsur_conf on dsur_conf.child_current_revision = 1
                                                 and dsur_conf.page_id = 143
                                                 and dsur_conf.child_id = v('P119_MASTER_ID');

