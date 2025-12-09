create or replace force editionable view interface_datamart.vw_gom_e2bfda_b_4_k_20_fda_19_r (
    id,
    product_id,
    master_id,
    revision,
    seq_num,
    b_4_k_20_fda_19_1a,
    b_4_k_20_fda_19_1b,
    last_modified_date,
    source_rowid
) as
    select
        src.id,
        src.product_id,
        src.master_id,
        src.revision,
        src.seq_num,
        src.b_4_k_20_fda_19_1a,
        src.b_4_k_20_fda_19_1b,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_gom_e2bfda_b_4_k_20_fda_19_r src;


-- sqlcl_snapshot {"hash":"fc849a185c7098412cf33111c651d527ed7ac16f","type":"VIEW","name":"VW_GOM_E2BFDA_B_4_K_20_FDA_19_R","schemaName":"INTERFACE_DATAMART","sxml":""}