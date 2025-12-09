-- liquibase formatted sql
-- changeset HALODB:1764246576874 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_e2br3_c_2_r_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_e2br3_c_2_r_delete_log.sql:null:2ff4387e5d61d2428c11488cbead4a612394c878:create

grant delete on halodb.vw_gom_e2br3_c_2_r_delete_log to halo;

grant insert on halodb.vw_gom_e2br3_c_2_r_delete_log to halo;

grant select on halodb.vw_gom_e2br3_c_2_r_delete_log to halo with grant option;

grant select on halodb.vw_gom_e2br3_c_2_r_delete_log to interface_datamart with grant option;

grant update on halodb.vw_gom_e2br3_c_2_r_delete_log to halo;

