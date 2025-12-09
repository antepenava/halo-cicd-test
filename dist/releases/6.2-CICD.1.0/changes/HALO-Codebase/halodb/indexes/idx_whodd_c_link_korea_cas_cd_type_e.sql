-- liquibase formatted sql
-- changeset HALODB:1764329266893 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_link_korea_cas_cd_type_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_link_korea_cas_cd_type_e.sql:null:2f5d32b5147cdc8ea3906a84f707633e0d90dc7c:create

create index halodb.idx_whodd_c_link_korea_cas_cd_type_e on
    halodb.whodd_c_link_korea_cas_cd (
        cd_type,
        entity_id
    );

