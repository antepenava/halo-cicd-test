-- liquibase formatted sql
-- changeset HALODB:1764329277347 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_unit_cd_lmd_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_unit_cd_lmd_e.sql:null:901b898e6fc1046262f1d0b75a9273a0e37fe5df:create

create index halodb.idx_whodd_c_unit_cd_lmd_e on
    halodb.whodd_c_unit_cd (
        last_modified_date,
        entity_id
    );

