-- liquibase formatted sql
-- changeset HALODB:1764329263042 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_full_company_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_full_company_e.sql:null:e35c91ef8c03f13b337a968b1093f90b2f109638:create

create index halodb.idx_whodd_c_full_company_e on
    halodb.whodd_c_full (
        company,
        whodd_c_version_id,
        entity_id
    );

