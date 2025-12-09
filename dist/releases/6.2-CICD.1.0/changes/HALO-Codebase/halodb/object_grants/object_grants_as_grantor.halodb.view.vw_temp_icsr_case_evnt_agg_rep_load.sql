-- liquibase formatted sql
-- changeset HALODB:1764246600312 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_temp_icsr_case_evnt_agg_rep_load.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_temp_icsr_case_evnt_agg_rep_load.sql:null:6267f948061bcdba985bfa9eeb694d67259c121c:create

grant delete on halodb.vw_temp_icsr_case_evnt_agg_rep_load to halo;

grant insert on halodb.vw_temp_icsr_case_evnt_agg_rep_load to halo;

grant select on halodb.vw_temp_icsr_case_evnt_agg_rep_load to halo with grant option;

grant select on halodb.vw_temp_icsr_case_evnt_agg_rep_load to interface_datamart with grant option;

grant update on halodb.vw_temp_icsr_case_evnt_agg_rep_load to halo;

