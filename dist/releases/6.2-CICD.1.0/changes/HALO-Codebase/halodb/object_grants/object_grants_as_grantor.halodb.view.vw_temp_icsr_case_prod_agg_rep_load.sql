-- liquibase formatted sql
-- changeset HALODB:1764246600344 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_temp_icsr_case_prod_agg_rep_load.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_temp_icsr_case_prod_agg_rep_load.sql:null:e8ea7c4c6985c75c08568821aefc0d88e97a7926:create

grant delete on halodb.vw_temp_icsr_case_prod_agg_rep_load to halo;

grant insert on halodb.vw_temp_icsr_case_prod_agg_rep_load to halo;

grant select on halodb.vw_temp_icsr_case_prod_agg_rep_load to halo with grant option;

grant select on halodb.vw_temp_icsr_case_prod_agg_rep_load to interface_datamart with grant option;

grant update on halodb.vw_temp_icsr_case_prod_agg_rep_load to halo;

