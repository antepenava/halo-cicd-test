-- liquibase formatted sql
-- changeset HALODB:1764329257982 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_link_korea_cas_cd_type_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_link_korea_cas_cd_type_e.sql:null:5d30462ee8ba806e1ea91a36825a094bf6d713b8:create

create index halodb.idx_whodd_b_link_korea_cas_cd_type_e on
    halodb.whodd_b_link_korea_cas_cd (
        cd_type,
        entity_id
    );

