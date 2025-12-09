create or replace force editionable view interface_datamart.vw_adr_sender_diagnosis (
    adr_sender_diagnosis_id,
    master_id,
    revision,
    seq_num,
    h_3_r_1a,
    h_3_r_1b,
    h_3_r_1b_soc_code,
    h_3_r_1b_hlgt_code,
    h_3_r_1b_hlt_code,
    h_3_r_1b_pt_code,
    h_3_r_1b_llt_code,
    last_modified_date,
    source_rowid
) as
    select
        src.id    as adr_sender_diagnosis_id,
        src.master_id,
        src.revision,
        src.seq_num,
        src.h_3_r_1a,
        src.h_3_r_1b,
        src.h_3_r_1b_soc_code,   -- B5
        src.h_3_r_1b_hlgt_code,   -- B5
        src.h_3_r_1b_hlt_code,   -- B5
        src.h_3_r_1b_pt_code,   -- B5
        src.h_3_r_1b_llt_code,   -- B5
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_gom_e2br3_h_3_r src;


-- sqlcl_snapshot {"hash":"6296b236fa643db72bd38f1e0d4d7e64845815cb","type":"VIEW","name":"VW_ADR_SENDER_DIAGNOSIS","schemaName":"INTERFACE_DATAMART","sxml":""}