-- liquibase formatted sql
-- changeset HALODB:1764329267523 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_link_korea_mpid_cd_lmd_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_link_korea_mpid_cd_lmd_e.sql:null:56e6364815da9ede75929b64c79f954388f8fd75:create

create index halodb.idx_whodd_c_link_korea_mpid_cd_lmd_e on
    halodb.whodd_c_link_korea_mpid_cd (
        last_modified_date,
        entity_id
    );

