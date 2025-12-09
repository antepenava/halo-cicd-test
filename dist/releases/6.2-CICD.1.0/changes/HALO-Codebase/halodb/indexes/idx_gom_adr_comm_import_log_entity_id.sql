-- liquibase formatted sql
-- changeset HALODB:1764329107661 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_adr_comm_import_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_adr_comm_import_log_entity_id.sql:null:0055ae4e12885a9396f1e7b76e74c02b3f41baa8:create

create index halodb.idx_gom_adr_comm_import_log_entity_id on
    halodb.gom_adr_comm_import_log (
        entity_id
    );

