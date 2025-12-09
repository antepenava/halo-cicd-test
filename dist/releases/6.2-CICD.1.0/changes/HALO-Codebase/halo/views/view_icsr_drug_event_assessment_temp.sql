-- liquibase formatted sql
-- changeset HALO:1764329056221 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_icsr_drug_event_assessment_temp.sql
-- sqlcl_snapshot src/database/halo/views/view_icsr_drug_event_assessment_temp.sql:null:5e1112d464aa7a23bb41641572443c0f5b8e5279:create

create or replace force editionable view halo.view_icsr_drug_event_assessment_temp (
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
    g_k_9_i_2_r_listedness
) as
    select
        rel.master_id,
        rel.product_id,
        rel.g_k_9_i_2_r_1,
        null g_k_9_i_2_r_1_eu,
        rel.g_k_9_i_2_r_2,
        rel.g_k_9_i_2_r_3,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 524
                and lv_charval2 = g_k_9_i_2_r_3
        )    g_k_9_i_2_r_3_eu,
        rel.g_k_9_i_3_1a,
        rel.g_k_9_i_3_1b,
        rel.g_k_9_i_3_2a,
        rel.g_k_9_i_3_2b,
        rel.g_k_9_i_4,
        rel.id,
        rel.revision,
        g_k_9_i_2_r_listedness
    from
        gom_e2br3_g_k_9_i rel;

