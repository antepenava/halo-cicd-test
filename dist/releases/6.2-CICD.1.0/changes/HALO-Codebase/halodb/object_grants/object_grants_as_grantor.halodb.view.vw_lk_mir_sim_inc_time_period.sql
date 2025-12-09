-- liquibase formatted sql
-- changeset HALODB:1764246588502 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_lk_mir_sim_inc_time_period.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_lk_mir_sim_inc_time_period.sql:null:db7600a7f9d580caff704e7e6837043c3a21af3b:create

grant delete on halodb.vw_lk_mir_sim_inc_time_period to halo;

grant insert on halodb.vw_lk_mir_sim_inc_time_period to halo;

grant select on halodb.vw_lk_mir_sim_inc_time_period to halo with grant option;

grant select on halodb.vw_lk_mir_sim_inc_time_period to interface_datamart with grant option;

grant update on halodb.vw_lk_mir_sim_inc_time_period to halo;

