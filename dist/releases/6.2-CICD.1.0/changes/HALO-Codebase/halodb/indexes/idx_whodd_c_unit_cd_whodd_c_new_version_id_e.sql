-- liquibase formatted sql
-- changeset HALODB:1764329277554 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_unit_cd_whodd_c_new_version_id_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_unit_cd_whodd_c_new_version_id_e.sql:null:78d71f9bc310650c18de59feef759bf5a6212d1f:create

create index halodb.idx_whodd_c_unit_cd_whodd_c_new_version_id_e on
    halodb.whodd_c_unit_cd (
        whodd_c_new_version_id,
        entity_id
    );

