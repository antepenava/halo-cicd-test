-- liquibase formatted sql
-- changeset HALO:1764329001445 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\temp_icsr_prod_g_k_r_agg_rep_load1.sql
-- sqlcl_snapshot src/database/halo/synonyms/temp_icsr_prod_g_k_r_agg_rep_load1.sql:null:037f2020b633589f138fc9c21b53e3e113af4f68:create

create or replace editionable synonym halo.temp_icsr_prod_g_k_r_agg_rep_load1 for halodb.vw_temp_icsr_prod_g_k_r_agg_rep_load1;

