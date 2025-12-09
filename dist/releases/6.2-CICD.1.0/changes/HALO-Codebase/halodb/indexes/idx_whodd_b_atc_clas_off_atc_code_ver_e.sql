-- liquibase formatted sql
-- changeset HALODB:1764329253587 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_atc_clas_off_atc_code_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_atc_clas_off_atc_code_ver_e.sql:null:1c390c07df7b835b7404cbff24c24b3e3a1562b3:create

create index halodb.idx_whodd_b_atc_clas_off_atc_code_ver_e on
    halodb.whodd_b_atc_classification (
        official_atc_code,
        whodd_b_version_id,
        entity_id
    );

