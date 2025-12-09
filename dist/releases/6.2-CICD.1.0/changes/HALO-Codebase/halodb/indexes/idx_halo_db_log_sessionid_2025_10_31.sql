-- liquibase formatted sql
-- changeset HALODB:1764329159275 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_sessionid_2025_10_31.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_sessionid_2025_10_31.sql:null:f7237ad97492fa1badba235c66a6fcabf75d9a54:create

create index halodb.idx_halo_db_log_sessionid_2025_10_31 on
    halodb.halo_db_log_tbl_2025_10_31 (
        session_id
    );

