-- liquibase formatted sql
-- changeset HALODB:1764329273294 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_pharma_prod_ings_phf_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_pharma_prod_ings_phf_ver_e.sql:null:27335eb99d9698afeb9f192111e46efdf7568a96:create

create index halodb.idx_whodd_c_pharma_prod_ings_phf_ver_e on
    halodb.whodd_c_pharma_prod (
        ings_phf,
        whodd_c_version_id,
        entity_id
    );

