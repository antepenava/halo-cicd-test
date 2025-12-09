-- liquibase formatted sql
-- changeset HALODB:1764329138423 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_process_master_x_territory_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_process_master_x_territory_delete_log_session_id.sql:null:d347c1df8eb276f22ed43d40eba4295ccd268cf1:create

create index halodb.idx_gom_process_master_x_territory_delete_log_session_id on
    halodb.gom_process_master_x_territory_delete_log (
        session_id
    );

