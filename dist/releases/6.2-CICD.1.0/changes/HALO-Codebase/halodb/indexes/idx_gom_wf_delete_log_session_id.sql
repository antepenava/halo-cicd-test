-- liquibase formatted sql
-- changeset HALODB:1764329147503 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_wf_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_wf_delete_log_session_id.sql:null:97892eadbd9d083f2dd0e316c3d84ac9d3e5d4ae:create

create index halodb.idx_gom_wf_delete_log_session_id on
    halodb.gom_wf_delete_log (
        session_id
    );

