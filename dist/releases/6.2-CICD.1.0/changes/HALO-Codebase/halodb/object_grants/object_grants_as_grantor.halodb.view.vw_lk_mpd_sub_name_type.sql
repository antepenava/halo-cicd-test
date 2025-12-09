-- liquibase formatted sql
-- changeset HALODB:1764246589379 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_lk_mpd_sub_name_type.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_lk_mpd_sub_name_type.sql:null:3ec60992e4108c1dff6b08cbbd62d62a082a2bd3:create

grant delete on halodb.vw_lk_mpd_sub_name_type to halo;

grant insert on halodb.vw_lk_mpd_sub_name_type to halo;

grant select on halodb.vw_lk_mpd_sub_name_type to halo with grant option;

grant select on halodb.vw_lk_mpd_sub_name_type to interface_datamart with grant option;

grant update on halodb.vw_lk_mpd_sub_name_type to halo;

