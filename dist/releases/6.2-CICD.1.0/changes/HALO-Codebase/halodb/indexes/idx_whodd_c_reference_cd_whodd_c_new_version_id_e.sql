-- liquibase formatted sql
-- changeset HALODB:1764329274999 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_reference_cd_whodd_c_new_version_id_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_reference_cd_whodd_c_new_version_id_e.sql:null:a35ddd84b7e5753acdf5abcea96debc886f0cacf:create

create index halodb.idx_whodd_c_reference_cd_whodd_c_new_version_id_e on
    halodb.whodd_c_reference_cd (
        whodd_c_new_version_id,
        entity_id
    );

