-- liquibase formatted sql
-- changeset HALODB:1764246598871 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mpd_substance_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mpd_substance_delete_log.sql:null:0ffeffd970f13c40bac02b76a70f580187c2a022:create

grant delete on halodb.vw_mpd_substance_delete_log to halo;

grant insert on halodb.vw_mpd_substance_delete_log to halo;

grant select on halodb.vw_mpd_substance_delete_log to halo with grant option;

grant select on halodb.vw_mpd_substance_delete_log to interface_datamart with grant option;

grant update on halodb.vw_mpd_substance_delete_log to halo;

