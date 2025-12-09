-- liquibase formatted sql
-- changeset HALODB:1764329258484 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_link_korea_mpid_cd_whodd_b_link_korea_old_version_id_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_link_korea_mpid_cd_whodd_b_link_korea_old_version_id_e.sql:null:b07771bbed945e22ac4ae1c4a31d3fa792bc4b5d:create

create index halodb.idx_whodd_b_link_korea_mpid_cd_whodd_b_link_korea_old_version_id_e on
    halodb.whodd_b_link_korea_mpid_cd (
        whodd_b_link_korea_old_version_id,
        entity_id
    );

