-- liquibase formatted sql
-- changeset HALO:1764328997690 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mpd_st_admin_route_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/mpd_st_admin_route_delete_log.sql:null:b792c21eaff8fb91c63c77a9e5b9a881ac07fcd5:create

create or replace editionable synonym halo.mpd_st_admin_route_delete_log for halodb.vw_mpd_st_admin_route_delete_log;

