-- liquibase formatted sql
-- changeset HALODB:1764329240207 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_st_admin_route_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_st_admin_route_delete_log_session_id.sql:null:1c8491d74eb7b05736f21987e0217e290cba3084:create

create index halodb.idx_mpd_st_admin_route_delete_log_session_id on
    halodb.mpd_st_admin_route_delete_log (
        session_id
    );

