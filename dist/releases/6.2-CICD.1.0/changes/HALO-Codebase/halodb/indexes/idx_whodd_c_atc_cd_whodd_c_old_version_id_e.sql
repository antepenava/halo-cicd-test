-- liquibase formatted sql
-- changeset HALODB:1764329261941 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_atc_cd_whodd_c_old_version_id_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_atc_cd_whodd_c_old_version_id_e.sql:null:091cd17bb3d2355e3b29aed512a710f61543d2e3:create

create index halodb.idx_whodd_c_atc_cd_whodd_c_old_version_id_e on
    halodb.whodd_c_atc_cd (
        whodd_c_old_version_id,
        entity_id
    );

