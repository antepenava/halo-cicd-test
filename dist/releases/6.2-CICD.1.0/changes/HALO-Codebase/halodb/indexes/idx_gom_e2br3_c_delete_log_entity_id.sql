-- liquibase formatted sql
-- changeset HALODB:1764329118712 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_c_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_c_delete_log_entity_id.sql:null:b9a1dbe0041d3b1fa704b94f9cf6e4511b52b470:create

create index halodb.idx_gom_e2br3_c_delete_log_entity_id on
    halodb.gom_e2br3_c_delete_log (
        entity_id
    );

