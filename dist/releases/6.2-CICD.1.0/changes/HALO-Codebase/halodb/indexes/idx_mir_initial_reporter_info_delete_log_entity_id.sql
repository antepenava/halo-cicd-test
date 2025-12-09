-- liquibase formatted sql
-- changeset HALODB:1764329210895 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_initial_reporter_info_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_initial_reporter_info_delete_log_entity_id.sql:null:affd156f200475f0ea6cf7c6f2e9d4bb8b39dc40:create

create index halodb.idx_mir_initial_reporter_info_delete_log_entity_id on
    halodb.mir_initial_reporter_info_delete_log (
        entity_id
    );

