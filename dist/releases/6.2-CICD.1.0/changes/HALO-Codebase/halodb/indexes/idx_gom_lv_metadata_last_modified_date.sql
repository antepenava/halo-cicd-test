-- liquibase formatted sql
-- changeset HALODB:1764329131574 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_lv_metadata_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_lv_metadata_last_modified_date.sql:null:7cc10cd4c25344761496d4c3dcc51b7d78a4c09f:create

create index halodb.idx_gom_lv_metadata_last_modified_date on
    halodb.gom_lv_metadata (
        last_modified_date
    );

