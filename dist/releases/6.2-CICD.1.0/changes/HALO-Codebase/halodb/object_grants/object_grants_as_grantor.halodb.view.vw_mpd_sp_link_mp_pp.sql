-- liquibase formatted sql
-- changeset HALODB:1764246598361 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mpd_sp_link_mp_pp.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mpd_sp_link_mp_pp.sql:null:f190740c019691c9556e64fcdb330575b46690b9:create

grant delete on halodb.vw_mpd_sp_link_mp_pp to halo;

grant insert on halodb.vw_mpd_sp_link_mp_pp to halo;

grant select on halodb.vw_mpd_sp_link_mp_pp to halo with grant option;

grant select on halodb.vw_mpd_sp_link_mp_pp to interface_datamart with grant option;

grant update on halodb.vw_mpd_sp_link_mp_pp to halo;

