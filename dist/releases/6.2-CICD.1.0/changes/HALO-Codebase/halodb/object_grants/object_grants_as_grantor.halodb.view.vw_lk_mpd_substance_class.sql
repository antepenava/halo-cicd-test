-- liquibase formatted sql
-- changeset HALODB:1764246589471 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_lk_mpd_substance_class.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_lk_mpd_substance_class.sql:null:dd5e1438f9ab049777c616732630c8ed29cbaba9:create

grant delete on halodb.vw_lk_mpd_substance_class to halo;

grant insert on halodb.vw_lk_mpd_substance_class to halo;

grant select on halodb.vw_lk_mpd_substance_class to halo with grant option;

grant select on halodb.vw_lk_mpd_substance_class to interface_datamart with grant option;

grant update on halodb.vw_lk_mpd_substance_class to halo;

