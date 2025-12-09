-- liquibase formatted sql
-- changeset HALODB:1764246600373 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_temp_icsr_keyword_agg_rep_load.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_temp_icsr_keyword_agg_rep_load.sql:null:4886066f275becfce498a94298df00ff30bd41d8:create

grant delete on halodb.vw_temp_icsr_keyword_agg_rep_load to halo;

grant insert on halodb.vw_temp_icsr_keyword_agg_rep_load to halo;

grant select on halodb.vw_temp_icsr_keyword_agg_rep_load to halo with grant option;

grant select on halodb.vw_temp_icsr_keyword_agg_rep_load to interface_datamart with grant option;

grant update on halodb.vw_temp_icsr_keyword_agg_rep_load to halo;

