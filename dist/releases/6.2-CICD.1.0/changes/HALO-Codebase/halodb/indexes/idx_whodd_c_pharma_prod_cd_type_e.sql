-- liquibase formatted sql
-- changeset HALODB:1764329273135 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_pharma_prod_cd_type_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_pharma_prod_cd_type_e.sql:null:a1bb5c5920cd5b834e4a93008e280e1ade93c9f6:create

create index halodb.idx_whodd_c_pharma_prod_cd_type_e on
    halodb.whodd_c_pharma_prod_cd (
        cd_type,
        entity_id
    );

