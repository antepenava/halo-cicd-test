-- liquibase formatted sql
-- changeset HALODB:1764329108383 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_agreements_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_agreements_delete_log_entity_id.sql:null:ef13c6c480a4cf9c2c80f066d40827db463b665d:create

create index halodb.idx_gom_agreements_delete_log_entity_id on
    halodb.gom_agreements_delete_log (
        entity_id
    );

