-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329949844 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_adr_drug_event.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_adr_drug_event.sql:null:3e403ab0e02b74cd067fc01857dfeafbd957f5eb:create

create or replace force editionable view interface_datamart.vw_adr_drug_event (
    adr_drug_event_id,
    adr_drug_id,
    adr_event_id,
    master_id,
    revision,
    seq_num,
    g_k_9_i_1,
    g_k_9_i_cn_1,
    g_k_9_i_cn_2,
    g_k_9_i_2_r_listedness,
    g_k_9_i_2_r_listedness_decode,
    g_k_9_i_2_r_1,
    g_k_9_i_2_r_1_decode,
    g_k_9_i_2_r_2,
    g_k_9_i_2_r_2_kr_1,
    g_k_9_i_2_r_cn_1,
    g_k_9_i_2_r_cn_2,
    g_k_9_i_2_r_2_local,
    g_k_9_i_2_r_3,
    g_k_9_i_2_r_3_decode,
    g_k_9_i_2_r_3_kr_1,
    g_k_9_i_2_r_3_kr_2,
    g_k_9_i_3_1a,
    g_k_9_i_3_1b,
    g_k_9_i_3_1b_decode,
    g_k_9_i_3_2a,
    g_k_9_i_3_2b,
    g_k_9_i_3_2b_decode,
    g_k_9_i_4,
    g_k_9_i_4_decode,
    ae_dechallenge,
    ae_rechallenge,
    aer_dechallenge,
    aer_rechallenge,
    dev_event_desc,
    dev_event_desc_local,
    last_modified_date,
    source_rowid
) as
    select
        src.id               as adr_drug_event_id,
        src.product_id       as adr_drug_id,
        src.event_id         as adr_event_id,
        src.master_id,
        src.revision,
        src.seq_num,
        src.g_k_9_i_1,
        src.g_k_9_i_cn_1,
        src.g_k_9_i_cn_2,
        src.g_k_9_i_2_r_listedness,
        (
            select
                lk.lv_charval1
            from
                halodb.vw_gom_lv lk
            where
                    lk.lv_refid = 520
                and lk.lv_numval1 = src.g_k_9_i_2_r_listedness
        )                    as g_k_9_i_2_r_listedness_decode,
        src.g_k_9_i_2_r_1,
        (
            select
                lk.lv_charval2
            from
                halodb.vw_gom_lv lk
            where
                    lk.lv_refid = 523
                and lk.lv_charval2 = src.g_k_9_i_2_r_1
        )                    as g_k_9_i_2_r_1_decode,
        src.g_k_9_i_2_r_2,
        src.g_k_9_i_2_r_2_kr_1,
        src.g_k_9_i_2_r_cn_1,
        src.g_k_9_i_2_r_cn_2,
        src.g_k_9_i_2_r_2_local,   -- B5
        src.g_k_9_i_2_r_3,
        (
            select
                lk.lv_charval2
            from
                halodb.vw_gom_lv lk
            where
                    lk.lv_refid = 524
                and lk.lv_charval2 = src.g_k_9_i_2_r_3
        )                    as g_k_9_i_2_r_3_decode,
        src.g_k_9_i_2_r_3_kr_1,
        src.g_k_9_i_2_r_3_kr_2,
        src.g_k_9_i_3_1a,
        src.g_k_9_i_3_1b,
        nvl((
            select
                lk.lv_charval2
            from
                halodb.vw_gom_lv lk
            where
                    lk.lv_refid = 516
                and lk.lv_charval1 = src.g_k_9_i_3_1b
        ), src.g_k_9_i_3_1b) as g_k_9_i_3_1b_decode,
        src.g_k_9_i_3_2a,
        src.g_k_9_i_3_2b,
        nvl((
            select
                lk.lv_charval2
            from
                halodb.vw_gom_lv lk
            where
                    lk.lv_refid = 516
                and lk.lv_charval1 = src.g_k_9_i_3_2b
        ), src.g_k_9_i_3_2b) as g_k_9_i_3_2b_decode,
        src.g_k_9_i_4,
        (
            select
                lk.lv_charval1
            from
                halodb.vw_gom_lv lk
            where
                    lk.lv_refid = 517
                and lk.lv_numval1 = src.g_k_9_i_4
        )                    as g_k_9_i_4_decode,
        src.ae_dechallenge,
        src.ae_rechallenge,
        src.aer_dechallenge,
        src.aer_rechallenge,
        src.dev_event_desc,   -- B8
        src.dev_event_desc_local,   -- B8
        src.last_modified_date,
        src.rowid            as source_rowid
    from
        halodb.vw_gom_e2br3_g_k_9_i src;

