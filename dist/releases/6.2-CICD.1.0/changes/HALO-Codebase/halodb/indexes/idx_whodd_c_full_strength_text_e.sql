-- liquibase formatted sql
-- changeset HALODB:1764329265347 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_full_strength_text_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_full_strength_text_e.sql:null:bff1c6bc78a1b1c85def65123701291052c110f5:create

create index halodb.idx_whodd_c_full_strength_text_e on
    halodb.whodd_c_full (
        strength_text,
        whodd_c_version_id,
        entity_id
    );

