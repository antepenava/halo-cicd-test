-- liquibase formatted sql
-- changeset HALO:1764329001220 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\temp_icsr_keyword_agg_rep_load.sql
-- sqlcl_snapshot src/database/halo/synonyms/temp_icsr_keyword_agg_rep_load.sql:null:6c581112938ceb0c4d89a565721608eac473a47f:create

create or replace editionable synonym halo.temp_icsr_keyword_agg_rep_load for halodb.vw_temp_icsr_keyword_agg_rep_load;

