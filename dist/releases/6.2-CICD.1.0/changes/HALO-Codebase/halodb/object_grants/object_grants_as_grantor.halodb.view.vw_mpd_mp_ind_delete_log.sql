-- liquibase formatted sql
-- changeset HALODB:1764246596829 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mpd_mp_ind_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mpd_mp_ind_delete_log.sql:null:ca08dba2706a9cae866288d3d961ea7efaafac12:create

grant delete on halodb.vw_mpd_mp_ind_delete_log to halo;

grant insert on halodb.vw_mpd_mp_ind_delete_log to halo;

grant select on halodb.vw_mpd_mp_ind_delete_log to halo with grant option;

grant select on halodb.vw_mpd_mp_ind_delete_log to interface_datamart with grant option;

grant update on halodb.vw_mpd_mp_ind_delete_log to halo;

