-- liquibase formatted sql
-- changeset HALODB:1764329273406 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_pharma_prod_ings_str_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_pharma_prod_ings_str_ver_e.sql:null:44dcf47c1d5a6eac4b8ada491aca19fd53a5a855:create

create index halodb.idx_whodd_c_pharma_prod_ings_str_ver_e on
    halodb.whodd_c_pharma_prod (
        ings_str,
        whodd_c_version_id,
        entity_id
    );

