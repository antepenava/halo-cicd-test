-- liquibase formatted sql
-- changeset HALODB:1764246588891 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_lk_mpd_concentration.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_lk_mpd_concentration.sql:null:5e9526ec6a4f0ff38ccb32f99018f396fd28b93e:create

grant delete on halodb.vw_lk_mpd_concentration to halo;

grant insert on halodb.vw_lk_mpd_concentration to halo;

grant select on halodb.vw_lk_mpd_concentration to halo with grant option;

grant select on halodb.vw_lk_mpd_concentration to interface_datamart with grant option;

grant update on halodb.vw_lk_mpd_concentration to halo;

