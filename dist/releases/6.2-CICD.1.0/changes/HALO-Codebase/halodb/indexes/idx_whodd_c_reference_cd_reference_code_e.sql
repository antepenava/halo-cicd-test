-- liquibase formatted sql
-- changeset HALODB:1764329274888 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_reference_cd_reference_code_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_reference_cd_reference_code_e.sql:null:0058e28cffa3e76f78744ed8a8f07a410c471aa2:create

create index halodb.idx_whodd_c_reference_cd_reference_code_e on
    halodb.whodd_c_reference_cd (
        reference_code,
        entity_id
    );

