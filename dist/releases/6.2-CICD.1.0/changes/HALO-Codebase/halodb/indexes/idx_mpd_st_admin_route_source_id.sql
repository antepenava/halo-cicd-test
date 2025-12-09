-- liquibase formatted sql
-- changeset HALODB:1764329240593 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_st_admin_route_source_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_st_admin_route_source_id.sql:null:46b66f08876c15646fc116240c39a77eda0ca36c:create

create index halodb.idx_mpd_st_admin_route_source_id on
    halodb.mpd_st_admin_route (
        mpd_st_source_id
    );

