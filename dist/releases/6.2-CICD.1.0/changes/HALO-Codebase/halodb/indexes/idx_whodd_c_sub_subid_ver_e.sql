-- liquibase formatted sql
-- changeset HALODB:1764329275974 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_sub_subid_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_sub_subid_ver_e.sql:null:15c70a13e404689388990480cf1d2e73910269b3:create

create unique index halodb.idx_whodd_c_sub_subid_ver_e on
    halodb.whodd_c_substance (
        substance_id,
        whodd_c_version_id,
        entity_id
    );

