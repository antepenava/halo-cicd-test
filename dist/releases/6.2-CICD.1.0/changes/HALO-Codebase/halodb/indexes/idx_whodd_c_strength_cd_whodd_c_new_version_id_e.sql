-- liquibase formatted sql
-- changeset HALODB:1764329275508 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_strength_cd_whodd_c_new_version_id_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_strength_cd_whodd_c_new_version_id_e.sql:null:2b5c5f6378b193e9bcaf824f231a29f536a4c18e:create

create index halodb.idx_whodd_c_strength_cd_whodd_c_new_version_id_e on
    halodb.whodd_c_strength_cd (
        whodd_c_new_version_id,
        entity_id
    );

