-- liquibase formatted sql
-- changeset HALODB:1764329258044 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_link_korea_cas_cd_whodd_b_link_korea_new_version_id_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_link_korea_cas_cd_whodd_b_link_korea_new_version_id_e.sql:null:f046bb32c0edfc0a250824fb2029245e6ca5b818:create

create index halodb.idx_whodd_b_link_korea_cas_cd_whodd_b_link_korea_new_version_id_e on
    halodb.whodd_b_link_korea_cas_cd (
        whodd_b_link_korea_new_version_id,
        entity_id
    );

