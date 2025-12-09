-- liquibase formatted sql
-- changeset HALODB:1764246596748 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mpd_mp_group_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mpd_mp_group_delete_log.sql:null:be95e72fdebfd9dfaf8fc3d0384bb1227ba5dc31:create

grant delete on halodb.vw_mpd_mp_group_delete_log to halo;

grant insert on halodb.vw_mpd_mp_group_delete_log to halo;

grant select on halodb.vw_mpd_mp_group_delete_log to halo with grant option;

grant select on halodb.vw_mpd_mp_group_delete_log to interface_datamart with grant option;

grant update on halodb.vw_mpd_mp_group_delete_log to halo;

