-- liquibase formatted sql
-- changeset HALODB:1764246598438 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mpd_sp_link_pi.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mpd_sp_link_pi.sql:null:15ba26421c7074802afbba0eb03591758304ce3f:create

grant delete on halodb.vw_mpd_sp_link_pi to halo;

grant insert on halodb.vw_mpd_sp_link_pi to halo;

grant select on halodb.vw_mpd_sp_link_pi to halo with grant option;

grant select on halodb.vw_mpd_sp_link_pi to interface_datamart with grant option;

grant update on halodb.vw_mpd_sp_link_pi to halo;

