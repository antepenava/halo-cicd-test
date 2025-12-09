-- liquibase formatted sql
-- changeset HALODB:1764329267026 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_link_korea_cas_cd_whodd_c_link_korea_old_version_id_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_link_korea_cas_cd_whodd_c_link_korea_old_version_id_e.sql:null:2bb455df10a62e9db8d880554cfc564df5b0a626:create

create index halodb.idx_whodd_c_link_korea_cas_cd_whodd_c_link_korea_old_version_id_e on
    halodb.whodd_c_link_korea_cas_cd (
        whodd_c_link_korea_old_version_id,
        entity_id
    );

