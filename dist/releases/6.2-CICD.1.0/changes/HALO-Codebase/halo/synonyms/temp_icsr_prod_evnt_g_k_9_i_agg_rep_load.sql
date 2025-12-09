-- liquibase formatted sql
-- changeset HALO:1764329001291 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\temp_icsr_prod_evnt_g_k_9_i_agg_rep_load.sql
-- sqlcl_snapshot src/database/halo/synonyms/temp_icsr_prod_evnt_g_k_9_i_agg_rep_load.sql:null:7af0f4e38dd0bc9730856205949e235fade703ac:create

create or replace editionable synonym halo.temp_icsr_prod_evnt_g_k_9_i_agg_rep_load for halodb.vw_temp_icsr_prod_evnt_g_k_9_i_agg_rep_load
;

