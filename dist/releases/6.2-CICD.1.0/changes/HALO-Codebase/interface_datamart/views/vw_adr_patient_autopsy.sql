-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329951881 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_adr_patient_autopsy.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_adr_patient_autopsy.sql:null:2b7f05530b065bf4381817f6baa0030184b64456:create

create or replace force editionable view interface_datamart.vw_adr_patient_autopsy (
    adr_patient_autopsy_id,
    master_id,
    revision,
    seq_num,
    d_9_4_r_1a,
    d_9_4_r_1b,
    d_9_4_r_1b_decode,
    d_9_4_r_1b_pt_code,
    d_9_4_r_1b_hlt_code,
    d_9_4_r_1b_hlgt_code,
    d_9_4_r_1b_soc_code,
    d_9_4_r_2,
    d_9_4_r_2_local,
    d_9_4_r_locallang,
    last_modified_date,
    source_rowid
) as
    select
        src.id    as adr_patient_autopsy_id,
        src.master_id,
        src.revision,
        src.seq_num,
        src.d_9_4_r_1a,
        src.d_9_4_r_1b,
        (
            select
                vw.llt_name
            from
                halodb.vw_meddra_low_level_term vw
            where
                    vw.llt_code = src.d_9_4_r_1b
                and vw.meddra_version = 26
                and vw.language_code = 'EN'
        )         as d_9_4_r_1b_decode,
        src.d_9_4_r_1b_pt_code,
        src.d_9_4_r_1b_hlt_code,
        src.d_9_4_r_1b_hlgt_code,
        src.d_9_4_r_1b_soc_code,
        src.d_9_4_r_2,
        src.d_9_4_r_2_local,   -- New and final
        src.d_9_4_r_locallang,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_gom_e2br3_d_9_4_r src;

