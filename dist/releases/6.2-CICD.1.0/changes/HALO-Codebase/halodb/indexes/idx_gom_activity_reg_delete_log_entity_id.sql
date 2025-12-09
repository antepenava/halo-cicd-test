-- liquibase formatted sql
-- changeset HALODB:1764329107415 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_activity_reg_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_activity_reg_delete_log_entity_id.sql:null:cb2d48bdbf6381147808189d083eed59ec25740b:create

create index halodb.idx_gom_activity_reg_delete_log_entity_id on
    halodb.gom_activity_reg_delete_log (
        entity_id
    );

