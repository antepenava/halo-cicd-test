-- liquibase formatted sql
-- changeset HALODB:1764329276742 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_thg_grp_cd_whodd_c_old_version_id_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_thg_grp_cd_whodd_c_old_version_id_e.sql:null:44c29f431a81a297dd2e3f864ffde5fc5db16d0d:create

create index halodb.idx_whodd_c_thg_grp_cd_whodd_c_old_version_id_e on
    halodb.whodd_c_thg_grp_cd (
        whodd_c_old_version_id,
        entity_id
    );

