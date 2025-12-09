-- liquibase formatted sql
-- changeset HALODB:1764246599203 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mpd_substance_subid_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mpd_substance_subid_delete_log.sql:null:d54b5a6aa6e144e697d3c6db75f6659feea12202:create

grant delete on halodb.vw_mpd_substance_subid_delete_log to halo;

grant insert on halodb.vw_mpd_substance_subid_delete_log to halo;

grant select on halodb.vw_mpd_substance_subid_delete_log to halo with grant option;

grant select on halodb.vw_mpd_substance_subid_delete_log to interface_datamart with grant option;

grant update on halodb.vw_mpd_substance_subid_delete_log to halo;

