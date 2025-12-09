-- liquibase formatted sql
-- changeset HALODB:1764329266959 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_link_korea_cas_cd_whodd_c_link_korea_new_version_id_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_link_korea_cas_cd_whodd_c_link_korea_new_version_id_e.sql:null:e62a408606fbf4c03f2255afabf36f1836bf9f90:create

create index halodb.idx_whodd_c_link_korea_cas_cd_whodd_c_link_korea_new_version_id_e on
    halodb.whodd_c_link_korea_cas_cd (
        whodd_c_link_korea_new_version_id,
        entity_id
    );

