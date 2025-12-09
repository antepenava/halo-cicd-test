-- liquibase formatted sql
-- changeset HALODB:1764329104857 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gmdn_ct_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gmdn_ct_code.sql:null:8080de6de7b60ac5608a7b04342e879b8e43bdc8:create

create index halodb.idx_gmdn_ct_code on
    halodb.gmdn_ct_hierarchy (
        gmdn_ct_code
    );

