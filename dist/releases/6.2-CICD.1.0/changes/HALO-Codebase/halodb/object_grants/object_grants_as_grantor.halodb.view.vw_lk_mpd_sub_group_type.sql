-- liquibase formatted sql
-- changeset HALODB:1764246589336 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_lk_mpd_sub_group_type.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_lk_mpd_sub_group_type.sql:null:19c043cb867b4b3d2b176b78ec670295ff1350f4:create

grant delete on halodb.vw_lk_mpd_sub_group_type to halo;

grant insert on halodb.vw_lk_mpd_sub_group_type to halo;

grant select on halodb.vw_lk_mpd_sub_group_type to halo with grant option;

grant select on halodb.vw_lk_mpd_sub_group_type to interface_datamart with grant option;

grant update on halodb.vw_lk_mpd_sub_group_type to halo;

