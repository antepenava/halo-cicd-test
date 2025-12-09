-- liquibase formatted sql
-- changeset HALO:1764329001016 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\temp_icsr_atc_data_agg_rep_load.sql
-- sqlcl_snapshot src/database/halo/synonyms/temp_icsr_atc_data_agg_rep_load.sql:null:263cced1709ba95a2fc1403d21c5363199798c38:create

create or replace editionable synonym halo.temp_icsr_atc_data_agg_rep_load for halodb.vw_temp_icsr_atc_data_agg_rep_load;

