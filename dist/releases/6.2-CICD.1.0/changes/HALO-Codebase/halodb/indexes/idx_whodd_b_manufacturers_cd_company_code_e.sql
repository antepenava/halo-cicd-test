-- liquibase formatted sql
-- changeset HALODB:1764329259667 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_manufacturers_cd_company_code_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_manufacturers_cd_company_code_e.sql:null:10452a6a56f0cbc696c9c2f3055499dc6316d871:create

create index halodb.idx_whodd_b_manufacturers_cd_company_code_e on
    halodb.whodd_b_manufacturers_cd (
        company_code,
        entity_id
    );

