-- liquibase formatted sql
-- changeset HALODB:1764329276268 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_substance_cd_whodd_c_new_version_id_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_substance_cd_whodd_c_new_version_id_e.sql:null:e56dc504d21e2c51d129c52c951af61d4fcae41d:create

create index halodb.idx_whodd_c_substance_cd_whodd_c_new_version_id_e on
    halodb.whodd_c_substance_cd (
        whodd_c_new_version_id,
        entity_id
    );

