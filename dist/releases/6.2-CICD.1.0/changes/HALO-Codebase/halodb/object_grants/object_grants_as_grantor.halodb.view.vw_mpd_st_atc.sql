-- liquibase formatted sql
-- changeset HALODB:1764246598572 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mpd_st_atc.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mpd_st_atc.sql:null:58a981cb719bebc83f74521b1ffc97d5870b795d:create

grant delete on halodb.vw_mpd_st_atc to halo;

grant insert on halodb.vw_mpd_st_atc to halo;

grant select on halodb.vw_mpd_st_atc to halo with grant option;

grant select on halodb.vw_mpd_st_atc to interface_datamart with grant option;

grant update on halodb.vw_mpd_st_atc to halo;

