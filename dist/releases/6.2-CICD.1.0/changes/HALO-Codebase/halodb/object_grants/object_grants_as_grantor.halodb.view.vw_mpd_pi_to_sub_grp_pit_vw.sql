-- liquibase formatted sql
-- changeset HALODB:1764246598041 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mpd_pi_to_sub_grp_pit_vw.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mpd_pi_to_sub_grp_pit_vw.sql:null:5936fe7c0b6951086a139508df1d08734125b70d:create

grant delete on halodb.vw_mpd_pi_to_sub_grp_pit_vw to halo;

grant insert on halodb.vw_mpd_pi_to_sub_grp_pit_vw to halo;

grant select on halodb.vw_mpd_pi_to_sub_grp_pit_vw to halo with grant option;

grant select on halodb.vw_mpd_pi_to_sub_grp_pit_vw to interface_datamart with grant option;

grant update on halodb.vw_mpd_pi_to_sub_grp_pit_vw to halo;

