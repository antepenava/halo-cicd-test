-- liquibase formatted sql
-- changeset HALODB:1764329137379 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_process_master_x_assignee_idx1_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_process_master_x_assignee_idx1_entity_id.sql:null:c03d676c3217577c76c62f62cbe6930fe7256ead:create

create index halodb.idx_gom_process_master_x_assignee_idx1_entity_id on
    halodb.gom_process_master_x_assignee (
        entity_id
    );

