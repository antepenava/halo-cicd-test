-- liquibase formatted sql
-- changeset HALODB:1764329132396 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_master_metadata_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_master_metadata_entity_id.sql:null:bb07647e30ad398810c892741397172e5383edf6:create

create index halodb.idx_gom_master_metadata_entity_id on
    halodb.gom_master_metadata (
        entity_id
    );

