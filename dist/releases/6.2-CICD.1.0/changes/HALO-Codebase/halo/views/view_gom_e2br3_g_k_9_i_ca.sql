-- liquibase formatted sql
-- changeset HALO:1764329052970 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_gom_e2br3_g_k_9_i_ca.sql
-- sqlcl_snapshot src/database/halo/views/view_gom_e2br3_g_k_9_i_ca.sql:null:275ff92c5702d79640d9105a11b4f8828d64aa92:create

create or replace force editionable view halo.view_gom_e2br3_g_k_9_i_ca (
    master_id,
    product_id,
    g_k_9_i_2_r_1,
    g_k_9_i_2_r_1_eu,
    g_k_9_i_2_r_2,
    g_k_9_i_2_r_3,
    g_k_9_i_2_r_3_eu,
    g_k_9_i_3_1a,
    g_k_9_i_3_1b,
    g_k_9_i_3_2a,
    g_k_9_i_3_2b,
    g_k_9_i_4,
    id,
    revision,
    event_id,
    e_i_1_1a,
    g_k_2_2,
    g_k_9_i_2_r_listedness,
    as_reported,
    as_determined,
    ae_dechallenge,
    ae_rechallenge,
    map_reported_term_id
) as
    select
        rel.master_id,
        rel.product_id,
        g_k_9_i_2_r_1,
        causality_source.lv_charval1           g_k_9_i_2_r_1_eu,
        g_k_9_i_2_r_2,
        g_k_9_i_2_r_3,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 524
                and lv_charval2 = g_k_9_i_2_r_3
                and rownum = 1                  --CA for now  26-Aug-2024
        )                                      g_k_9_i_2_r_3_eu,
        rel.g_k_9_i_3_1a,
        (
            select
                lv_charval2
            from
                gom_lv
            where
                    lv_refid = 516
                and lv_charval1 = rel.g_k_9_i_3_1b
        )                                      g_k_9_i_3_1b,
        rel.g_k_9_i_3_2a,
        (
            select
                lv_charval2
            from
                gom_lv
            where
                    lv_refid = 516
                and lv_charval1 = rel.g_k_9_i_3_2b
        )                                      g_k_9_i_3_2b,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 517
                and lv_numval1 = rel.g_k_9_i_4
        )                                      g_k_9_i_4,
        rel.id,
        rel.revision,
        events.id                              event_id,
        events.e_i_1_1a,
        drugs.g_k_2_2,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 520
                and lv_numval1 = g_k_9_i_2_r_listedness
        )                                      g_k_9_i_2_r_listedness,
        nvl(causality_source.as_reported, 0)   as_reported,
        nvl(causality_source.as_determined, 0) as_determined,
        decode(ae_dechallenge, 0, 'Neg', 1, 'Pos',
               2, 'Unk', 3, 'N/A', null)       ae_dechallenge,
        decode(ae_rechallenge, 0, 'Neg', 1, 'Pos',
               2, 'Unk', 3, 'N/A', null)       ae_rechallenge,
        map_reported_term_id
    from
        gom_e2br3_g_k_9_i rel
        left join (
            select
                lv_charval1,
                lv_numval2 as_reported,
                lv_numval3 as_determined,
                lv_charval2,
                lv_refid
            from
                gom_lv
        )                 causality_source on causality_source.lv_refid = 523
                              and causality_source.lv_charval2 = g_k_9_i_2_r_1
        join gom_e2br3_e       events on events.master_id = rel.master_id
                                   and events.revision = rel.revision
                                   and events.id = rel.event_id
        join gom_e2br3_g_k     drugs on drugs.master_id = rel.master_id
                                    and drugs.revision = rel.revision
                                    and drugs.id = rel.product_id;

