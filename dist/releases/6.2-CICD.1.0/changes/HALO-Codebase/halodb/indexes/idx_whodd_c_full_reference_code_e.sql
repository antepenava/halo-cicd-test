-- liquibase formatted sql
-- changeset HALODB:1764329264894 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_full_reference_code_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_full_reference_code_e.sql:null:e4ba8aa313fcf2eab221c002a1c687d783de7352:create

create index halodb.idx_whodd_c_full_reference_code_e on
    halodb.whodd_c_full (
        reference_code,
        whodd_c_version_id,
        entity_id
    );

