-- liquibase formatted sql
-- changeset HALO:1764329001583 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\temp_icsr_rec_lvl_agg_rep_load.sql
-- sqlcl_snapshot src/database/halo/synonyms/temp_icsr_rec_lvl_agg_rep_load.sql:null:da15b707fae443acc658b277c372254b6ac78725:create

create or replace editionable synonym halo.temp_icsr_rec_lvl_agg_rep_load for halodb.vw_temp_icsr_rec_lvl_agg_rep_load;

