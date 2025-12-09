-- liquibase formatted sql
-- changeset HALODB:1764329129087 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_event_adjudication_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_event_adjudication_delete_log_session_id.sql:null:0281103fc62daf7bb91f5f06bbd908e068a604c2:create

create index halodb.idx_gom_event_adjudication_delete_log_session_id on
    halodb.gom_event_adjudication_delete_log (
        session_id
    );

