-- liquibase formatted sql
-- changeset HALODB:1764246588850 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_lk_mpd_auth_type.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_lk_mpd_auth_type.sql:null:fcf91fc36cd29316406909a5b21b8c60822fa9fa:create

grant delete on halodb.vw_lk_mpd_auth_type to halo;

grant insert on halodb.vw_lk_mpd_auth_type to halo;

grant select on halodb.vw_lk_mpd_auth_type to halo with grant option;

grant select on halodb.vw_lk_mpd_auth_type to interface_datamart with grant option;

grant update on halodb.vw_lk_mpd_auth_type to halo;

