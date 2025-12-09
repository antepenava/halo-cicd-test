-- liquibase formatted sql
-- changeset HALODB:1764329246044 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_substance_name_misspelling_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_substance_name_misspelling_delete_log_session_id.sql:null:c25f3bc56bdeb42f8c7426aa2a81c3012da30566:create

create index halodb.idx_mpd_substance_name_misspelling_delete_log_session_id on
    halodb.mpd_substance_name_misspelling_delete_log (
        session_id
    );

