-- liquibase formatted sql
-- changeset HALODB:1764329172385 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_map_reported_term_reported_prd_type_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_map_reported_term_reported_prd_type_id.sql:null:e00c0b6475d479e403fbfe0ef47b78eba40d9ad4:create

create index halodb.idx_map_reported_term_reported_prd_type_id on
    halodb.map_reported_term (
        reported_prd_type_id
    );

