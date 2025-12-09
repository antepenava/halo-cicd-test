-- liquibase formatted sql
-- changeset HALODB:1764246600436 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_temp_icsr_prod_g_k_r_agg_rep_load.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_temp_icsr_prod_g_k_r_agg_rep_load.sql:null:d7b90e3eb982187e6b375586799d68129828cd75:create

grant delete on halodb.vw_temp_icsr_prod_g_k_r_agg_rep_load to halo;

grant insert on halodb.vw_temp_icsr_prod_g_k_r_agg_rep_load to halo;

grant select on halodb.vw_temp_icsr_prod_g_k_r_agg_rep_load to halo with grant option;

grant select on halodb.vw_temp_icsr_prod_g_k_r_agg_rep_load to interface_datamart with grant option;

grant update on halodb.vw_temp_icsr_prod_g_k_r_agg_rep_load to halo;

