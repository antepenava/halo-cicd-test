-- liquibase formatted sql
-- changeset HALODB:1764329258321 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_link_korea_mpid_cd_lmd_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_link_korea_mpid_cd_lmd_e.sql:null:cdc1f84a0145f2c183cb6ad8cf574ccc977b67ff:create

create index halodb.idx_whodd_b_link_korea_mpid_cd_lmd_e on
    halodb.whodd_b_link_korea_mpid_cd (
        last_modified_date,
        entity_id
    );

