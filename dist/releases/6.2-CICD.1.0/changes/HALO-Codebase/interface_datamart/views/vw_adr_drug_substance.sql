-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329950099 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_adr_drug_substance.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_adr_drug_substance.sql:null:50e87e572b6e5fd7a4682256e03f07abb2f32b1c:create

create or replace force editionable view interface_datamart.vw_adr_drug_substance (
    adr_drug_substance_id,
    adr_drug_id,
    master_id,
    revision,
    seq_num,
    g_k_2_3_r_1,
    g_k_2_3_r_1_kr_1a,
    g_k_2_3_r_1_kr_1b,
    g_k_2_3_r_1_local,
    g_k_2_3_r_2a,
    g_k_2_3_r_2b,
    g_k_2_3_r_3a,
    g_k_2_3_r_3b,
    g_k_2_3_r_3b_decode,
    substance_name_override,
    subid_target_override,
    map_icsr_substance_term_id,
    migration_substance_term,
    migration_substance_type,
    migration_substance_code,
    whodrug_id,
    whodrug_version,
    coded_mpd_substance_id,
    coded_modified_date,
    last_modified_date,
    source_rowid
) as
    select
        src.id             as adr_drug_substance_id,
        src.product_id     as adr_drug_id,
        src.master_id,
        src.revision,
        src.seq_num,
        src.g_k_2_3_r_1,
        src.g_k_2_3_r_1_kr_1a,
        src.g_k_2_3_r_1_kr_1b,
        src.g_k_2_3_r_1_local,   -- B5
        src.g_k_2_3_r_2a,
        src.g_k_2_3_r_2b,
        src.g_k_2_3_r_3a,
        src.g_k_2_3_r_3b,
        (
            select
                lk.display
            from
                halodb.vw_gom_ucum_units lk   -- Must use View
            where
                    lk.strength_unit = 1
                and lk.code = src.g_k_2_3_r_3b
        )                  as g_k_2_3_r_3b_decode,
        src.substance_name_override,
        src.subid_target_override,
        src.map_icsr_substance_term_id,
        src.migration_substance_term,
        src.migration_substance_type,
        src.migration_substance_code,
        src.whodrug_id,
        src.whodrug_version,
        m.mpd_substance_id as coded_mpd_substance_id,
        m.modified_date    as coded_modified_date,
        src.last_modified_date,
        src.rowid          as source_rowid
    from
        halodb.vw_gom_e2br3_g_k_2_3_r     src
        left join halodb.vw_map_icsr_substance_term m on src.map_icsr_substance_term_id = m.map_icsr_substance_term_id;

