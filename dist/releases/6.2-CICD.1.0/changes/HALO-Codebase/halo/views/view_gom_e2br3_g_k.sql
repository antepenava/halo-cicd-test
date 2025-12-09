-- liquibase formatted sql
-- changeset HALO:1764329052428 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_gom_e2br3_g_k.sql
-- sqlcl_snapshot src/database/halo/views/view_gom_e2br3_g_k.sql:null:d7c778832f41eb0263901e2f9c9c77a64f7efe48:create

create or replace force editionable view halo.view_gom_e2br3_g_k (
    master_id,
    g_k_1,
    g_k_2_2,
    g_k_2_4,
    g_k_2_5,
    g_k_3_1,
    g_k_3_2,
    g_k_3_3,
    g_k_8,
    g_k_5a,
    g_k_5b,
    g_k_6a,
    g_k_6b,
    g_k_11,
    id,
    revision,
    product_id,
    sort_order,
    g_k_8_r3_display_value,
    drug_name_override,
    map_reported_term_id,
    seq_num
) as
    select
        prod.master_id,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 514
                and lv_numval1 = g_k_1
        ) g_k_1,
        g_k_2_2,
        (
            select
                territory
                || ' ('
                || iso2char
                || ')'
            from
                view_territories
            where
                iso2char = g_k_2_4
        ) g_k_2_4,
        (
            select
                lv_charval2
            from
                gom_lv
            where
                    lv_refid = 502
                and lv_charval1 = g_k_2_5
        ) g_k_2_5,
        g_k_3_1,
        (
            select
                territory
                || ' ('
                || iso2char
                || ')'
            from
                view_territories
            where
                iso2char = g_k_3_2
        ) g_k_3_2,
        g_k_3_3,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 515
                and lv_numval1 = g_k_8
        ) g_k_8,
        g_k_5a,
        g_k_5b,
        g_k_6a,
        g_k_6b,
        g_k_11,
        prod.id,
        prod.revision,
        (
      -- Product coding details (get unique, specific medicinal product if available)
      -- Note: This has been changed quite a bit back and forth - design review / performance impact needed before updating! 14-12-2023 PSP
            select
                m.master_id
            from
                     gom_process_master m
                join mpd_mp p on p.master_id = m.master_id
                                 and p.revision = m.revision
                                 and m.current_revision = 1
                                 and p.halo_code = prod.mpid_target_override /* i.e. PRD123456 */
        ) product_id,
        sort_order,
        (
            select
                lv_charval2
            from
                gom_lv
            where
                    lv_refid = 515
                and lv_numval1 = g_k_8
        ) g_k_8_r3_display_value,
        drug_name_override,
        map_reported_term_id,
        seq_num
    from
        gom_e2br3_g_k prod;

