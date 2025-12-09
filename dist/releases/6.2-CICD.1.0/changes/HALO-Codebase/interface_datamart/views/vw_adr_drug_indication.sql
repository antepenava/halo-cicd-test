-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329949953 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_adr_drug_indication.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_adr_drug_indication.sql:null:4555c9f34f6db586cf4fe653b53d31bfbc41309f:create

create or replace force editionable view interface_datamart.vw_adr_drug_indication (
    adr_drug_indication_id,
    adr_drug_id,
    master_id,
    revision,
    seq_num,
    g_k_7_r_1,
    g_k_7_r_1_local,
    g_k_7_r_2a,
    g_k_7_r_2b,
    g_k_7_r_2b_soc_code,
    g_k_7_r_2b_hlgt_code,
    g_k_7_r_2b_hlt_code,
    g_k_7_r_2b_pt_code,
    last_modified_date,
    source_rowid
) as
    select
        src.id         as adr_drug_indication_id,
        src.product_id as adr_drug_id,
        src.master_id,
        src.revision,
        src.seq_num,
        src.g_k_7_r_1,
        src.g_k_7_r_1_local,   -- B5
        src.g_k_7_r_2a,
        src.g_k_7_r_2b,
        src.g_k_7_r_2b_soc_code,
        src.g_k_7_r_2b_hlgt_code,
        src.g_k_7_r_2b_hlt_code,
        src.g_k_7_r_2b_pt_code,
        src.last_modified_date,
        src.rowid      as source_rowid
    from
        halodb.vw_gom_e2br3_g_k_7_r src;

