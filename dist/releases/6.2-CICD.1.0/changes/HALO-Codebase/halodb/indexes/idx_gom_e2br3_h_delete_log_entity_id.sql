-- liquibase formatted sql
-- changeset HALODB:1764329128326 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_h_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_h_delete_log_entity_id.sql:null:aebaf2e5a58383cc09c23b89bfffe471a32a3f55:create

create index halodb.idx_gom_e2br3_h_delete_log_entity_id on
    halodb.gom_e2br3_h_delete_log (
        entity_id
    );

