-- liquibase formatted sql
-- changeset HALODB:1764329247480 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_substance_subid_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_substance_subid_delete_log_session_id.sql:null:0c6921f4c3c9c39c801348a097b61663108d3d1f:create

create index halodb.idx_mpd_substance_subid_delete_log_session_id on
    halodb.mpd_substance_subid_delete_log (
        session_id
    );

