-- liquibase formatted sql
-- changeset HALODB:1764329273544 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_pharma_prod_str_only_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_pharma_prod_str_only_ver_e.sql:null:b9a807829c21f1cd960ca68cb0409bb2a111cd6c:create

create index halodb.idx_whodd_c_pharma_prod_str_only_ver_e on
    halodb.whodd_c_pharma_prod (
        str_only,
        whodd_c_version_id,
        entity_id
    );

