-- liquibase formatted sql
-- changeset HALODB:1764329274129 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_prod_group_cd_whodd_c_new_version_id_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_prod_group_cd_whodd_c_new_version_id_e.sql:null:5b4d21a21049118a4cd5479e7c62e934d75150f6:create

create index halodb.idx_whodd_c_prod_group_cd_whodd_c_new_version_id_e on
    halodb.whodd_c_prod_group_cd (
        whodd_c_new_version_id,
        entity_id
    );

