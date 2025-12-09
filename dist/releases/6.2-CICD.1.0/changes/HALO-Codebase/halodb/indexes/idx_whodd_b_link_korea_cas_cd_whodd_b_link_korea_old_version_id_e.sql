-- liquibase formatted sql
-- changeset HALODB:1764329258101 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_link_korea_cas_cd_whodd_b_link_korea_old_version_id_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_link_korea_cas_cd_whodd_b_link_korea_old_version_id_e.sql:null:c03cbbdda3376e4c2b0dc002eaf17902ade71f13:create

create index halodb.idx_whodd_b_link_korea_cas_cd_whodd_b_link_korea_old_version_id_e on
    halodb.whodd_b_link_korea_cas_cd (
        whodd_b_link_korea_old_version_id,
        entity_id
    );

