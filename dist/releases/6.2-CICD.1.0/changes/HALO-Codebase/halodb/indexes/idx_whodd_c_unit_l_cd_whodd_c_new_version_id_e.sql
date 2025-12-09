-- liquibase formatted sql
-- changeset HALODB:1764329278014 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_unit_l_cd_whodd_c_new_version_id_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_unit_l_cd_whodd_c_new_version_id_e.sql:null:23ce489da9d0a6c771a038ca930e57867464c0b5:create

create index halodb.idx_whodd_c_unit_l_cd_whodd_c_new_version_id_e on
    halodb.whodd_c_unit_l_cd (
        whodd_c_new_version_id,
        entity_id
    );

