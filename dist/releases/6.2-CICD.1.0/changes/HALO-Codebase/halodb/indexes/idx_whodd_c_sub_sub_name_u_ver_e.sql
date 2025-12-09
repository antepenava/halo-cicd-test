-- liquibase formatted sql
-- changeset HALODB:1764329275798 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_sub_sub_name_u_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_sub_sub_name_u_ver_e.sql:null:13960aeba6215a4b7cb5ec351940d21761f3d706:create

create index halodb.idx_whodd_c_sub_sub_name_u_ver_e on
    halodb.whodd_c_substance ( upper(substance_name),
        whodd_c_version_id,
        entity_id
    );

