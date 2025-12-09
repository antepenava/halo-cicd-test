-- liquibase formatted sql
-- changeset HALODB:1764329113005 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_data_loader_staging_final_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_data_loader_staging_final_entity_id.sql:null:1f64d79ede57d19112a455a3d9559163cd892422:create

create index halodb.idx_gom_data_loader_staging_final_entity_id on
    halodb.gom_data_loader_staging_final (
        entity_id
    );

