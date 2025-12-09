-- liquibase formatted sql
-- changeset HALODB:1764329273970 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_prod_group_cd_lmd_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_prod_group_cd_lmd_e.sql:null:f29078982aa215f99d28ff5e2b2daf60c1133a28:create

create index halodb.idx_whodd_c_prod_group_cd_lmd_e on
    halodb.whodd_c_prod_group_cd (
        last_modified_date,
        entity_id
    );

