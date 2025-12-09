-- liquibase formatted sql
-- changeset HALODB:1764329276941 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_thg_grp_id_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_thg_grp_id_ver_e.sql:null:9107fbf09a7359fab626ea972a35c3d7beab0895:create

create unique index halodb.idx_whodd_c_thg_grp_id_ver_e on
    halodb.whodd_c_thg_grp (
        thg_grp_id,
        whodd_c_version_id,
        entity_id
    );

