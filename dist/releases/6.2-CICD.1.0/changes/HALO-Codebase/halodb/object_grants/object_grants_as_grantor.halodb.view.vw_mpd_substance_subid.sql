-- liquibase formatted sql
-- changeset HALODB:1764246599169 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mpd_substance_subid.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mpd_substance_subid.sql:null:6c34714360447762cb509a24426b427364a5c254:create

grant delete on halodb.vw_mpd_substance_subid to halo;

grant insert on halodb.vw_mpd_substance_subid to halo;

grant select on halodb.vw_mpd_substance_subid to halo with grant option;

grant select on halodb.vw_mpd_substance_subid to interface_datamart with grant option;

grant update on halodb.vw_mpd_substance_subid to halo;

