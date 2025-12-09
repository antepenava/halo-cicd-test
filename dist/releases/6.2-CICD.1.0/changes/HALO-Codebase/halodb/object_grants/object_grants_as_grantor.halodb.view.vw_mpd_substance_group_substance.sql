-- liquibase formatted sql
-- changeset HALODB:1764246598969 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mpd_substance_group_substance.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mpd_substance_group_substance.sql:null:21ed5abfa87002049927fc045077d40b8f2f5776:create

grant delete on halodb.vw_mpd_substance_group_substance to halo;

grant insert on halodb.vw_mpd_substance_group_substance to halo;

grant select on halodb.vw_mpd_substance_group_substance to halo with grant option;

grant select on halodb.vw_mpd_substance_group_substance to interface_datamart with grant option;

grant update on halodb.vw_mpd_substance_group_substance to halo;

