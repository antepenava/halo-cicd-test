-- liquibase formatted sql
-- changeset HALODB:1764329270530 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_med_prod_lmd_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_med_prod_lmd_e.sql:null:bbff926e98d00e0d4370e103403a36abddf13452:create

create index halodb.idx_whodd_c_med_prod_lmd_e on
    halodb.whodd_c_med_prod (
        last_modified_date,
        entity_id
    );

