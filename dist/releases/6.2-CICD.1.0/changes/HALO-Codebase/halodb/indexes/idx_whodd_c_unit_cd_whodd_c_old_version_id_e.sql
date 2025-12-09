-- liquibase formatted sql
-- changeset HALODB:1764329277624 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_unit_cd_whodd_c_old_version_id_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_unit_cd_whodd_c_old_version_id_e.sql:null:7c0e8b98879fb0965edb552059780b237f83685c:create

create index halodb.idx_whodd_c_unit_cd_whodd_c_old_version_id_e on
    halodb.whodd_c_unit_cd (
        whodd_c_old_version_id,
        entity_id
    );

