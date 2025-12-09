-- liquibase formatted sql
-- changeset HALODB:1764329275558 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_strength_cd_whodd_c_old_version_id_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_strength_cd_whodd_c_old_version_id_e.sql:null:cc4f5239ebbbf362bbf11167d87ad30e9934f168:create

create index halodb.idx_whodd_c_strength_cd_whodd_c_old_version_id_e on
    halodb.whodd_c_strength_cd (
        whodd_c_old_version_id,
        entity_id
    );

