-- liquibase formatted sql
-- changeset HALODB:1764329261011 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_substances_cd_lmd_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_substances_cd_lmd_e.sql:null:bb3eddcc9b5103cca1b702bbc276181e1e93f6f3:create

create index halodb.idx_whodd_b_substances_cd_lmd_e on
    halodb.whodd_b_substances_cd (
        last_modified_date,
        entity_id
    );

