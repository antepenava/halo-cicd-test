-- liquibase formatted sql
-- changeset HALODB:1764329266622 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_ingredient_cd_whodd_c_old_version_id_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_ingredient_cd_whodd_c_old_version_id_e.sql:null:08961d94a0d7a2582f3ea7c6f389d5de71def7c3:create

create index halodb.idx_whodd_c_ingredient_cd_whodd_c_old_version_id_e on
    halodb.whodd_c_ingredient_cd (
        whodd_c_old_version_id,
        entity_id
    );

