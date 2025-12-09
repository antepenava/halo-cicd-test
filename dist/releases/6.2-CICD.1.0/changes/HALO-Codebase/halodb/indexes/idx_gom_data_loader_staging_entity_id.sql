-- liquibase formatted sql
-- changeset HALODB:1764329112920 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_data_loader_staging_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_data_loader_staging_entity_id.sql:null:7ee4958c9e94dd8520ac9405d95abd263c8f87f1:create

create index halodb.idx_gom_data_loader_staging_entity_id on
    halodb.gom_data_loader_staging (
        entity_id
    );

