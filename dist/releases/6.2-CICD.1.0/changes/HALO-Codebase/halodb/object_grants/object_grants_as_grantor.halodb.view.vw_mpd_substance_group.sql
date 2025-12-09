-- liquibase formatted sql
-- changeset HALODB:1764246598900 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mpd_substance_group.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mpd_substance_group.sql:null:243b74cbef41056d72c6842ce325641fae3342bb:create

grant delete on halodb.vw_mpd_substance_group to halo;

grant insert on halodb.vw_mpd_substance_group to halo;

grant select on halodb.vw_mpd_substance_group to halo with grant option;

grant select on halodb.vw_mpd_substance_group to interface_datamart with grant option;

grant update on halodb.vw_mpd_substance_group to halo;

