-- liquibase formatted sql
-- changeset HALO:1764329001721 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\temp_icsr_whodd_data_agg_rep_load.sql
-- sqlcl_snapshot src/database/halo/synonyms/temp_icsr_whodd_data_agg_rep_load.sql:null:8a568ad5041c22644965ac8f6a62aa71dcc429ec:create

create or replace editionable synonym halo.temp_icsr_whodd_data_agg_rep_load for halodb.vw_temp_icsr_whodd_data_agg_rep_load;

