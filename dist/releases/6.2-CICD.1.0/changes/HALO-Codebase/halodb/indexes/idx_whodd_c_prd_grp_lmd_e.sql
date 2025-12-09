-- liquibase formatted sql
-- changeset HALODB:1764329273646 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_prd_grp_lmd_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_prd_grp_lmd_e.sql:null:3675da8158b4cc4fe78754192ef4b76ec874aec5:create

create index halodb.idx_whodd_c_prd_grp_lmd_e on
    halodb.whodd_c_prod_group (
        last_modified_date,
        entity_id
    );

