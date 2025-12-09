-- liquibase formatted sql
-- changeset HALO:1764329001371 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\temp_icsr_prod_g_k_r_agg_rep_load.sql
-- sqlcl_snapshot src/database/halo/synonyms/temp_icsr_prod_g_k_r_agg_rep_load.sql:null:f612e502a6725abef4e2fbb5a2c65e3a93b6668c:create

create or replace editionable synonym halo.temp_icsr_prod_g_k_r_agg_rep_load for halodb.vw_temp_icsr_prod_g_k_r_agg_rep_load;

