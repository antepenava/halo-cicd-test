-- liquibase formatted sql
-- changeset HALODB:1764329278992 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_unit_x_lmd_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_unit_x_lmd_e.sql:null:5febbdd5759720de414dafe28cd8c52293bfcfd6:create

create index halodb.idx_whodd_c_unit_x_lmd_e on
    halodb.whodd_c_unit_x (
        last_modified_date,
        entity_id
    );

