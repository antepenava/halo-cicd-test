-- liquibase formatted sql
-- changeset HALODB:1764246588805 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_lk_mpd_auth_status.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_lk_mpd_auth_status.sql:null:7cb29eebbaf404acd16409636d3826d881b97bb4:create

grant delete on halodb.vw_lk_mpd_auth_status to halo;

grant insert on halodb.vw_lk_mpd_auth_status to halo;

grant select on halodb.vw_lk_mpd_auth_status to halo with grant option;

grant select on halodb.vw_lk_mpd_auth_status to interface_datamart with grant option;

grant update on halodb.vw_lk_mpd_auth_status to halo;

