-- liquibase formatted sql
-- changeset HALODB:1764246577060 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_e2br3_c_5_1_r_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_e2br3_c_5_1_r_delete_log.sql:null:0197163f45bd1e256701fa4bf0c3d511bff5a2ce:create

grant delete on halodb.vw_gom_e2br3_c_5_1_r_delete_log to halo;

grant insert on halodb.vw_gom_e2br3_c_5_1_r_delete_log to halo;

grant select on halodb.vw_gom_e2br3_c_5_1_r_delete_log to halo with grant option;

grant select on halodb.vw_gom_e2br3_c_5_1_r_delete_log to interface_datamart with grant option;

grant update on halodb.vw_gom_e2br3_c_5_1_r_delete_log to halo;

