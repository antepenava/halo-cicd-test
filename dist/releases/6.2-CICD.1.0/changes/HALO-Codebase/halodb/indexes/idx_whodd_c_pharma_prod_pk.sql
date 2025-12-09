-- liquibase formatted sql
-- changeset HALODB:1764329273494 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_pharma_prod_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_pharma_prod_pk.sql:null:1734cfd24dfdec11c933a23669bbc765a1f57090:create

create unique index halodb.idx_whodd_c_pharma_prod_pk on
    halodb.whodd_c_pharma_prod (
        whodd_c_pharma_prod_id
    );

