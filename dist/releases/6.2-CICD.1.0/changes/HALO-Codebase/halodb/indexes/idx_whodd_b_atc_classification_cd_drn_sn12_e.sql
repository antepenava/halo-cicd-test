-- liquibase formatted sql
-- changeset HALODB:1764329253845 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_atc_classification_cd_drn_sn12_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_atc_classification_cd_drn_sn12_e.sql:null:19dfc7f3e5da084409a4a4d11dc60239b3bf1e3c:create

create index halodb.idx_whodd_b_atc_classification_cd_drn_sn12_e on
    halodb.whodd_b_atc_classification_cd (
        drug_record_number,
        seq_num1,
        seq_num2,
        entity_id
    );

