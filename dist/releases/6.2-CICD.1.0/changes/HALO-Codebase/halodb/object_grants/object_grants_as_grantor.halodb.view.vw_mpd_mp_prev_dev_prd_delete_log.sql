-- liquibase formatted sql
-- changeset HALODB:1764246597589 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mpd_mp_prev_dev_prd_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mpd_mp_prev_dev_prd_delete_log.sql:null:8c4851fd3eff7aabf204c96252360d267783c368:create

grant delete on halodb.vw_mpd_mp_prev_dev_prd_delete_log to halo;

grant insert on halodb.vw_mpd_mp_prev_dev_prd_delete_log to halo;

grant select on halodb.vw_mpd_mp_prev_dev_prd_delete_log to halo with grant option;

grant select on halodb.vw_mpd_mp_prev_dev_prd_delete_log to interface_datamart with grant option;

grant update on halodb.vw_mpd_mp_prev_dev_prd_delete_log to halo;

