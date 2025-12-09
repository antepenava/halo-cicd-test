-- liquibase formatted sql
-- changeset HALODB:1764329278077 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_unit_l_cd_whodd_c_old_version_id_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_unit_l_cd_whodd_c_old_version_id_e.sql:null:551a515a4bf4d76d7b91790754dd006873ad2401:create

create index halodb.idx_whodd_c_unit_l_cd_whodd_c_old_version_id_e on
    halodb.whodd_c_unit_l_cd (
        whodd_c_old_version_id,
        entity_id
    );

