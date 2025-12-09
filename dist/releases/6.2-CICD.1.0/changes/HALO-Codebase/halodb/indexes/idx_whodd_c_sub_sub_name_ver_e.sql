-- liquibase formatted sql
-- changeset HALODB:1764329275858 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_sub_sub_name_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_sub_sub_name_ver_e.sql:null:818f2acd719f6cf54dfe92a72a0e7c6e5ae8e7d5:create

create index halodb.idx_whodd_c_sub_sub_name_ver_e on
    halodb.whodd_c_substance (
        substance_name,
        whodd_c_version_id,
        entity_id
    );

