-- liquibase formatted sql
-- changeset HALODB:1764246588946 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_lk_mpd_concentration_prefix.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_lk_mpd_concentration_prefix.sql:null:d063c6626ba44037be25da095d026e22aefc3474:create

grant delete on halodb.vw_lk_mpd_concentration_prefix to halo;

grant insert on halodb.vw_lk_mpd_concentration_prefix to halo;

grant select on halodb.vw_lk_mpd_concentration_prefix to halo with grant option;

grant select on halodb.vw_lk_mpd_concentration_prefix to interface_datamart with grant option;

grant update on halodb.vw_lk_mpd_concentration_prefix to halo;

