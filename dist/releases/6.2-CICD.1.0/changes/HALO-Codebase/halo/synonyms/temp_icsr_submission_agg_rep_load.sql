-- liquibase formatted sql
-- changeset HALO:1764329001655 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\temp_icsr_submission_agg_rep_load.sql
-- sqlcl_snapshot src/database/halo/synonyms/temp_icsr_submission_agg_rep_load.sql:null:c4ad969bd8041682f96e13ecd8d09b80a6df2525:create

create or replace editionable synonym halo.temp_icsr_submission_agg_rep_load for halodb.vw_temp_icsr_submission_agg_rep_load;

