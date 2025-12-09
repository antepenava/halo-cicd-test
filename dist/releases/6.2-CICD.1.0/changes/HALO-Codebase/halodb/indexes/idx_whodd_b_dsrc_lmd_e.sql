-- liquibase formatted sql
-- changeset HALODB:1764329256851 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_dsrc_lmd_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_dsrc_lmd_e.sql:null:0156db1b974943ef2000416580febefaf86d8c1a:create

create index halodb.idx_whodd_b_dsrc_lmd_e on
    halodb.whodd_b_dsource (
        last_modified_date,
        entity_id
    );

