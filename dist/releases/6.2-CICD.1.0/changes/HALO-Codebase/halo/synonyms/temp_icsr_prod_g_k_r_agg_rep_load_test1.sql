-- liquibase formatted sql
-- changeset HALO:1764329001509 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\temp_icsr_prod_g_k_r_agg_rep_load_test1.sql
-- sqlcl_snapshot src/database/halo/synonyms/temp_icsr_prod_g_k_r_agg_rep_load_test1.sql:null:b98ebd86db37eff8ed29ce537c5c3289ab7220a3:create

create or replace editionable synonym halo.temp_icsr_prod_g_k_r_agg_rep_load_test1 for halodb.vw_temp_icsr_prod_g_k_r_agg_rep_load_test1
;

