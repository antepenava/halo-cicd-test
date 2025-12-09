-- liquibase formatted sql
-- changeset HALODB:1764329228200 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_pp_roa_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_pp_roa_delete_log_session_id.sql:null:a70c26dd761065bfc37fe48d207e3270020f3965:create

create index halodb.idx_mpd_mp_pp_roa_delete_log_session_id on
    halodb.mpd_mp_pp_roa_delete_log (
        session_id
    );

