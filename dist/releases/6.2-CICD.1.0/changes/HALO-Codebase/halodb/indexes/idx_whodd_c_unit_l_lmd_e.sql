-- liquibase formatted sql
-- changeset HALODB:1764329278227 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_unit_l_lmd_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_unit_l_lmd_e.sql:null:cb424b6a395cd99795d2ad3986e7dcb5f4bb9e16:create

create index halodb.idx_whodd_c_unit_l_lmd_e on
    halodb.whodd_c_unit_l (
        last_modified_date
    );

