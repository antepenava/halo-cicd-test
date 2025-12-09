-- liquibase formatted sql
-- changeset HALODB:1764246576211 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_e2bfda_b_4_k_20_fda_19_r_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_e2bfda_b_4_k_20_fda_19_r_delete_log.sql:null:ef98bef86ac6d02171ab92c4963ca6bc85231dad:create

grant delete on halodb.vw_gom_e2bfda_b_4_k_20_fda_19_r_delete_log to halo;

grant insert on halodb.vw_gom_e2bfda_b_4_k_20_fda_19_r_delete_log to halo;

grant select on halodb.vw_gom_e2bfda_b_4_k_20_fda_19_r_delete_log to halo with grant option;

grant select on halodb.vw_gom_e2bfda_b_4_k_20_fda_19_r_delete_log to interface_datamart with grant option;

grant update on halodb.vw_gom_e2bfda_b_4_k_20_fda_19_r_delete_log to halo;

