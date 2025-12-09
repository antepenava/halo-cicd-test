-- liquibase formatted sql
-- changeset HALODB:1764246598603 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mpd_st_atc_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mpd_st_atc_delete_log.sql:null:0b97b1c5302b9a4cbfc28f8c5ca1085c3203787b:create

grant delete on halodb.vw_mpd_st_atc_delete_log to halo;

grant insert on halodb.vw_mpd_st_atc_delete_log to halo;

grant select on halodb.vw_mpd_st_atc_delete_log to halo with grant option;

grant select on halodb.vw_mpd_st_atc_delete_log to interface_datamart with grant option;

grant update on halodb.vw_mpd_st_atc_delete_log to halo;

