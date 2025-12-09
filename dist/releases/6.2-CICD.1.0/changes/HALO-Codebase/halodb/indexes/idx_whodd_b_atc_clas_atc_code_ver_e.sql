-- liquibase formatted sql
-- changeset HALODB:1764329253142 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_atc_clas_atc_code_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_atc_clas_atc_code_ver_e.sql:null:d48929f164236ec997c676f159be876183c30a74:create

create index halodb.idx_whodd_b_atc_clas_atc_code_ver_e on
    halodb.whodd_b_atc_classification (
        atc_code,
        whodd_b_version_id,
        entity_id
    );

