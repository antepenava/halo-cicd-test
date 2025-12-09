-- liquibase formatted sql
-- changeset HALODB:1764329229384 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_prev_dev_prd_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_prev_dev_prd_delete_log_session_id.sql:null:8a7f2cda310c61b174941136285e8317b67ce6f7:create

create index halodb.idx_mpd_mp_prev_dev_prd_delete_log_session_id on
    halodb.mpd_mp_prev_dev_prd_delete_log (
        session_id
    );

