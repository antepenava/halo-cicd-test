-- liquibase formatted sql
-- changeset HALODB:1764329262783 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_countries_lmd_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_countries_lmd_e.sql:null:5f3ec8f28051aa1059a23f66dd495f7ab21c15f5:create

create index halodb.idx_whodd_c_countries_lmd_e on
    halodb.whodd_c_countries (
        last_modified_date,
        entity_id
    );

