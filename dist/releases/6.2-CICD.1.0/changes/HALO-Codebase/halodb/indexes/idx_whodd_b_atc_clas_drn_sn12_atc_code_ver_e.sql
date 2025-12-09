-- liquibase formatted sql
-- changeset HALODB:1764329253266 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_atc_clas_drn_sn12_atc_code_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_atc_clas_drn_sn12_atc_code_ver_e.sql:null:1109f89f35f07bff673157aeab8b053b78f9c824:create

create unique index halodb.idx_whodd_b_atc_clas_drn_sn12_atc_code_ver_e on
    halodb.whodd_b_atc_classification (
        drug_record_number,
        seq_num1,
        seq_num2,
        atc_code,
        whodd_b_version_id,
        entity_id
    );

