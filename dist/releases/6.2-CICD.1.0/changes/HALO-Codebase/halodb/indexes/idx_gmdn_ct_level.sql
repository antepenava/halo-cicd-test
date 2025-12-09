-- liquibase formatted sql
-- changeset HALODB:1764329105527 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gmdn_ct_level.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gmdn_ct_level.sql:null:54f12fd6574be48f4b8bab5490c80eed110f276f:create

create index halodb.idx_gmdn_ct_level on
    halodb.gmdn_ct_hierarchy (
        gmdn_level
    );

