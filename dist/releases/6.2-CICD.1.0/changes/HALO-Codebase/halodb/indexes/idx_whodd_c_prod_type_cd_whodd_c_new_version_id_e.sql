-- liquibase formatted sql
-- changeset HALODB:1764329274482 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_prod_type_cd_whodd_c_new_version_id_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_prod_type_cd_whodd_c_new_version_id_e.sql:null:6adac30931201ebb37b369f3db439fc3d96ad5d5:create

create index halodb.idx_whodd_c_prod_type_cd_whodd_c_new_version_id_e on
    halodb.whodd_c_prod_type_cd (
        whodd_c_new_version_id,
        entity_id
    );

