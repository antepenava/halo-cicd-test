-- liquibase formatted sql
-- changeset HALODB:1764329275616 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_sub_cas_num_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_sub_cas_num_ver_e.sql:null:c692cb9aa3955cb30170f7e5d0b21ed2c8f9cbde:create

create index halodb.idx_whodd_c_sub_cas_num_ver_e on
    halodb.whodd_c_substance (
        cas_number,
        whodd_c_version_id,
        entity_id
    );

