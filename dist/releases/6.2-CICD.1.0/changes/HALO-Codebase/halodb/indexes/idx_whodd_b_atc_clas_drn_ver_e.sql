-- liquibase formatted sql
-- changeset HALODB:1764329253458 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_atc_clas_drn_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_atc_clas_drn_ver_e.sql:null:276aa022b19f16f13c66c38d020f2b2f806eea70:create

create index halodb.idx_whodd_b_atc_clas_drn_ver_e on
    halodb.whodd_b_atc_classification (
        drug_record_number,
        whodd_b_version_id,
        entity_id
    );

