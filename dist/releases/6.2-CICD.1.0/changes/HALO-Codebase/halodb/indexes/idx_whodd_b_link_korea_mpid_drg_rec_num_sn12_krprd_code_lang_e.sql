-- liquibase formatted sql
-- changeset HALODB:1764329258532 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_link_korea_mpid_drg_rec_num_sn12_krprd_code_lang_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_link_korea_mpid_drg_rec_num_sn12_krprd_code_lang_e.sql:null:2899b53cfdd58c4644c69f5945b0da95c6930f9a:create

create index halodb.idx_whodd_b_link_korea_mpid_drg_rec_num_sn12_krprd_code_lang_e on
    halodb.whodd_b_link_korea_mpid (
        drug_record_number,
        seq_num1,
        seq_num2,
        kr_std_prod_code,
        entity_id
    );

