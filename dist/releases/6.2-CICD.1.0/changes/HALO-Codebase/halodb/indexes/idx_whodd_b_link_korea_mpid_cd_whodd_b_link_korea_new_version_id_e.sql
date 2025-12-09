-- liquibase formatted sql
-- changeset HALODB:1764329258438 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_link_korea_mpid_cd_whodd_b_link_korea_new_version_id_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_link_korea_mpid_cd_whodd_b_link_korea_new_version_id_e.sql:null:3e3b502ccef70a0cb164b8ebc50a7944d8677d6d:create

create index halodb.idx_whodd_b_link_korea_mpid_cd_whodd_b_link_korea_new_version_id_e on
    halodb.whodd_b_link_korea_mpid_cd (
        whodd_b_link_korea_new_version_id,
        entity_id
    );

