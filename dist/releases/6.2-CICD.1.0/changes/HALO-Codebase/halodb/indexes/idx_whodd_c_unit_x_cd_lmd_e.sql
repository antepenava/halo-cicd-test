-- liquibase formatted sql
-- changeset HALODB:1764329278554 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_unit_x_cd_lmd_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_unit_x_cd_lmd_e.sql:null:18c78e3abdc509bd498a110381a7266fc04455c2:create

create index halodb.idx_whodd_c_unit_x_cd_lmd_e on
    halodb.whodd_c_unit_x_cd (
        last_modified_date,
        entity_id
    );

