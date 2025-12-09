-- liquibase formatted sql
-- changeset HALODB:1764329253396 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_atc_clas_drn_sn1_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_atc_clas_drn_sn1_ver_e.sql:null:9de89cca42f8b722ebd7e2712184b89c8cc0a2c9:create

create index halodb.idx_whodd_b_atc_clas_drn_sn1_ver_e on
    halodb.whodd_b_atc_classification (
        drug_record_number,
        seq_num1,
        whodd_b_version_id,
        entity_id
    );

