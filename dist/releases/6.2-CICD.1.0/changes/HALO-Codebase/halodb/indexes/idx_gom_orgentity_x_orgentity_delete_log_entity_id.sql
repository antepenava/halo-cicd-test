-- liquibase formatted sql
-- changeset HALODB:1764329134774 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_orgentity_x_orgentity_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_orgentity_x_orgentity_delete_log_entity_id.sql:null:d37dfa3b44fb3dece3760cb3873a0c567bddba2c:create

create index halodb.idx_gom_orgentity_x_orgentity_delete_log_entity_id on
    halodb.gom_orgentity_x_orgentity_delete_log (
        entity_id
    );

