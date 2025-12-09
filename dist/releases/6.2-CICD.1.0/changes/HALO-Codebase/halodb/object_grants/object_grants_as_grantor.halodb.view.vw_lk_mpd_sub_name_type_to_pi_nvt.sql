-- liquibase formatted sql
-- changeset HALODB:1764246589429 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_lk_mpd_sub_name_type_to_pi_nvt.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_lk_mpd_sub_name_type_to_pi_nvt.sql:null:081f6f9228561c41f73088c20ee586f77ce7ca85:create

grant delete on halodb.vw_lk_mpd_sub_name_type_to_pi_nvt to halo;

grant insert on halodb.vw_lk_mpd_sub_name_type_to_pi_nvt to halo;

grant select on halodb.vw_lk_mpd_sub_name_type_to_pi_nvt to halo with grant option;

grant select on halodb.vw_lk_mpd_sub_name_type_to_pi_nvt to interface_datamart with grant option;

grant update on halodb.vw_lk_mpd_sub_name_type_to_pi_nvt to halo;

