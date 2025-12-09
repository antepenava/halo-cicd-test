-- liquibase formatted sql
-- changeset HALODB:1764329122139 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_d_9_4_r_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_d_9_4_r_delete_log_session_id.sql:null:29d217d545e8ea61a2ad79820a5c032449237185:create

create index halodb.idx_gom_e2br3_d_9_4_r_delete_log_session_id on
    halodb.gom_e2br3_d_9_4_r_delete_log (
        session_id
    );

