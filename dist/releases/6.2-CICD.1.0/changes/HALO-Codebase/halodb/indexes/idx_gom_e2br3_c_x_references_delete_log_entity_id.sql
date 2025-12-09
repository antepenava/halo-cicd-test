-- liquibase formatted sql
-- changeset HALODB:1764329119035 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_c_x_references_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_c_x_references_delete_log_entity_id.sql:null:e189a00364f97c76b760bc3e6dcb8d6607885b3d:create

create index halodb.idx_gom_e2br3_c_x_references_delete_log_entity_id on
    halodb.gom_e2br3_c_x_references_delete_log (
        entity_id
    );

