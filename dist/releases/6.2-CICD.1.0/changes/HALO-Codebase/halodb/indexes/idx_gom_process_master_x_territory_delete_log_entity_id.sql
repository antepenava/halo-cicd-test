-- liquibase formatted sql
-- changeset HALODB:1764329138357 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_process_master_x_territory_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_process_master_x_territory_delete_log_entity_id.sql:null:7f43932cf491482c6deac5d4425e0a4a9e2bcabc:create

create index halodb.idx_gom_process_master_x_territory_delete_log_entity_id on
    halodb.gom_process_master_x_territory_delete_log (
        entity_id
    );

