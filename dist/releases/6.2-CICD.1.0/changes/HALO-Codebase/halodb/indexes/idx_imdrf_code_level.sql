-- liquibase formatted sql
-- changeset HALODB:1764329169029 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_imdrf_code_level.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_imdrf_code_level.sql:null:d2512d2b94dda983948f39089bccedd540c6be41:create

create index halodb.idx_imdrf_code_level on
    halodb.imdrf (
        entity_id,
        code_level
    );

