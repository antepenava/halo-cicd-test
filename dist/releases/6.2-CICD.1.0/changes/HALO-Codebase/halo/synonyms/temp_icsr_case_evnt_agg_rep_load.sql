-- liquibase formatted sql
-- changeset HALO:1764329001084 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\temp_icsr_case_evnt_agg_rep_load.sql
-- sqlcl_snapshot src/database/halo/synonyms/temp_icsr_case_evnt_agg_rep_load.sql:null:0d7b476a7794fbc746190f8f9e01e3fb7625292c:create

create or replace editionable synonym halo.temp_icsr_case_evnt_agg_rep_load for halodb.vw_temp_icsr_case_evnt_agg_rep_load;

