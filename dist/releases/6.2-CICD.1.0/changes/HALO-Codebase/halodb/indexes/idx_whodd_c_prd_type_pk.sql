-- liquibase formatted sql
-- changeset HALODB:1764329273815 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_prd_type_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_prd_type_pk.sql:null:5acfa34ecd16887854644b630556ce00bb3c6cae:create

create unique index halodb.idx_whodd_c_prd_type_pk on
    halodb.whodd_c_prod_type (
        whodd_c_prod_type_id
    );

