-- liquibase formatted sql
-- changeset HALODB:1764329215385 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_reporter_details_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_reporter_details_delete_log_entity_id.sql:null:fcd995175460cdffbc3fb21df782a4aed86c6862:create

create index halodb.idx_mir_reporter_details_delete_log_entity_id on
    halodb.mir_reporter_details_delete_log (
        entity_id
    );

