-- liquibase formatted sql
-- changeset HALODB:1764246597669 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mpd_pi_combinations.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mpd_pi_combinations.sql:null:76d957c713207aeb481e06169695f3f91b222000:create

grant delete on halodb.vw_mpd_pi_combinations to halo;

grant insert on halodb.vw_mpd_pi_combinations to halo;

grant select on halodb.vw_mpd_pi_combinations to halo with grant option;

grant select on halodb.vw_mpd_pi_combinations to interface_datamart with grant option;

grant update on halodb.vw_mpd_pi_combinations to halo;

