-- liquibase formatted sql
-- changeset HALODB:1764246600499 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_temp_icsr_prod_g_k_r_agg_rep_load_test1.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_temp_icsr_prod_g_k_r_agg_rep_load_test1.sql:null:3575944dfb305413a3f1801d6bbd7529f80b3fa5:create

grant delete on halodb.vw_temp_icsr_prod_g_k_r_agg_rep_load_test1 to halo;

grant insert on halodb.vw_temp_icsr_prod_g_k_r_agg_rep_load_test1 to halo;

grant select on halodb.vw_temp_icsr_prod_g_k_r_agg_rep_load_test1 to halo with grant option;

grant select on halodb.vw_temp_icsr_prod_g_k_r_agg_rep_load_test1 to interface_datamart with grant option;

grant update on halodb.vw_temp_icsr_prod_g_k_r_agg_rep_load_test1 to halo;

