-- liquibase formatted sql
-- changeset HALODB:1764329108446 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_agreements_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_agreements_delete_log_session_id.sql:null:8c264c790eb42683f7e7831c5cf988dea663beb2:create

create index halodb.idx_gom_agreements_delete_log_session_id on
    halodb.gom_agreements_delete_log (
        session_id
    );

