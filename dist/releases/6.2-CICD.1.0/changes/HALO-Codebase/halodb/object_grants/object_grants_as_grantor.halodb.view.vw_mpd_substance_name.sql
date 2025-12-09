-- liquibase formatted sql
-- changeset HALODB:1764246599036 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mpd_substance_name.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mpd_substance_name.sql:null:992199bc253e7816a7b8920e71480883daf5b3a9:create

grant delete on halodb.vw_mpd_substance_name to halo;

grant insert on halodb.vw_mpd_substance_name to halo;

grant select on halodb.vw_mpd_substance_name to halo with grant option;

grant select on halodb.vw_mpd_substance_name to interface_datamart with grant option;

grant update on halodb.vw_mpd_substance_name to halo;

