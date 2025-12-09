-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329949116 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_adr_drug_additional.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_adr_drug_additional.sql:null:1427e431fe943daf514e3b7ab4bf98484b7718f0:create

create or replace force editionable view interface_datamart.vw_adr_drug_additional (
    adr_drug_additional_id,
    adr_drug_id,
    master_id,
    revision,
    g_k_10_r,
    seq_num,
    last_modified_date,
    source_rowid
) as
    select
        src.id         as adr_drug_additional_id,
        src.product_id as adr_drug_id,
        src.master_id,
        src.revision,
        src.g_k_10_r,
        src.seq_num,
        src.last_modified_date,
        src.rowid      as source_rowid
    from
        halodb.vw_gom_e2br3_g_k_10_r src;

