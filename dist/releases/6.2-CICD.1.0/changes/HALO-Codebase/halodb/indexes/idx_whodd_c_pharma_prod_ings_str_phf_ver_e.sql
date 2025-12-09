-- liquibase formatted sql
-- changeset HALODB:1764329273353 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_pharma_prod_ings_str_phf_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_pharma_prod_ings_str_phf_ver_e.sql:null:a4c286861e8a7bf99b8d2475228a276e54442c86:create

create index halodb.idx_whodd_c_pharma_prod_ings_str_phf_ver_e on
    halodb.whodd_c_pharma_prod (
        ings_str_phf,
        whodd_c_version_id,
        entity_id
    );

