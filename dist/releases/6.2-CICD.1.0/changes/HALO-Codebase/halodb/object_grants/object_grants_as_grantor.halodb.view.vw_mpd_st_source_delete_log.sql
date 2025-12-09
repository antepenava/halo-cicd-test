-- liquibase formatted sql
-- changeset HALODB:1764246598809 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mpd_st_source_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mpd_st_source_delete_log.sql:null:2b7173a2cf707114b27ebe656a1626a96f068a7a:create

grant delete on halodb.vw_mpd_st_source_delete_log to halo;

grant insert on halodb.vw_mpd_st_source_delete_log to halo;

grant select on halodb.vw_mpd_st_source_delete_log to halo with grant option;

grant select on halodb.vw_mpd_st_source_delete_log to interface_datamart with grant option;

grant update on halodb.vw_mpd_st_source_delete_log to halo;

