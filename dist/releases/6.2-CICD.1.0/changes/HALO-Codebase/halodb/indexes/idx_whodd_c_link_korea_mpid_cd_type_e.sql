-- liquibase formatted sql
-- changeset HALODB:1764329267647 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_link_korea_mpid_cd_type_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_link_korea_mpid_cd_type_e.sql:null:8d9b2c757b50310a18ba9aa6777c93c8ffaca3ab:create

create index halodb.idx_whodd_c_link_korea_mpid_cd_type_e on
    halodb.whodd_c_link_korea_mpid_cd (
        cd_type,
        entity_id
    );

