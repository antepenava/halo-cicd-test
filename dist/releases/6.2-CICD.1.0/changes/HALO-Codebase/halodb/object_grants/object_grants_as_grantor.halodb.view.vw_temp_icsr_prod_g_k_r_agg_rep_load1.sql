-- liquibase formatted sql
-- changeset HALODB:1764246600467 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_temp_icsr_prod_g_k_r_agg_rep_load1.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_temp_icsr_prod_g_k_r_agg_rep_load1.sql:null:52a1704994f7bf474285a7913f76008cadae2682:create

grant delete on halodb.vw_temp_icsr_prod_g_k_r_agg_rep_load1 to halo;

grant insert on halodb.vw_temp_icsr_prod_g_k_r_agg_rep_load1 to halo;

grant select on halodb.vw_temp_icsr_prod_g_k_r_agg_rep_load1 to halo with grant option;

grant select on halodb.vw_temp_icsr_prod_g_k_r_agg_rep_load1 to interface_datamart with grant option;

grant update on halodb.vw_temp_icsr_prod_g_k_r_agg_rep_load1 to halo;

