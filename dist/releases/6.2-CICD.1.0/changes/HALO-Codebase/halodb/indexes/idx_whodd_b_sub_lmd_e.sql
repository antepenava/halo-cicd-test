-- liquibase formatted sql
-- changeset HALODB:1764329260583 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_sub_lmd_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_sub_lmd_e.sql:null:36216017f717f58bcde6fd795cf3d426e06ec812:create

create index halodb.idx_whodd_b_sub_lmd_e on
    halodb.whodd_b_substances (
        last_modified_date,
        entity_id
    );

