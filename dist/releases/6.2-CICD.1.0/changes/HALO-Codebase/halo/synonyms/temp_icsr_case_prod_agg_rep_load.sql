-- liquibase formatted sql
-- changeset HALO:1764329001149 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\temp_icsr_case_prod_agg_rep_load.sql
-- sqlcl_snapshot src/database/halo/synonyms/temp_icsr_case_prod_agg_rep_load.sql:null:61a91bbc9b4eb6db974aed26d6e5db5e609c286c:create

create or replace editionable synonym halo.temp_icsr_case_prod_agg_rep_load for halodb.vw_temp_icsr_case_prod_agg_rep_load;

