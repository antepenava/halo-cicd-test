-- liquibase formatted sql
-- changeset HALODB:1764329278361 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_unit_lmd_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_unit_lmd_e.sql:null:d062f7b631946b91694c809a813f93e1d3026548:create

create index halodb.idx_whodd_c_unit_lmd_e on
    halodb.whodd_c_unit (
        last_modified_date,
        entity_id
    );

