-- liquibase formatted sql
-- changeset HALODB:1764329231430 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_pi_inspecific_term_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_pi_inspecific_term_delete_log_session_id.sql:null:921aa8dc0858a2f8cac552eeedcd5620e9a004b2:create

create index halodb.idx_mpd_pi_inspecific_term_delete_log_session_id on
    halodb.mpd_pi_inspecific_term_delete_log (
        session_id
    );

