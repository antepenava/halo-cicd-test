-- liquibase formatted sql
-- changeset HALODB:1764329277003 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_thg_grp_lmd_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_thg_grp_lmd_e.sql:null:f46b8b743dcd6e391cbffb40ec832ed6e8f045fb:create

create index halodb.idx_whodd_c_thg_grp_lmd_e on
    halodb.whodd_c_thg_grp (
        last_modified_date,
        entity_id
    );

