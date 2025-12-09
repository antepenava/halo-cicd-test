-- liquibase formatted sql
-- changeset HALODB:1764246582634 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_process_master_x_study_reg.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_process_master_x_study_reg.sql:null:0c11be3170875ffdbc56ea5f2c5d2e59e0bc144f:create

grant delete on halodb.vw_gom_process_master_x_study_reg to halo;

grant insert on halodb.vw_gom_process_master_x_study_reg to halo;

grant select on halodb.vw_gom_process_master_x_study_reg to halo with grant option;

grant select on halodb.vw_gom_process_master_x_study_reg to interface_datamart with grant option;

grant update on halodb.vw_gom_process_master_x_study_reg to halo;

