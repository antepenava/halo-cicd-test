-- liquibase formatted sql
-- changeset HALO:1764329000954 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\temp_atc_data.sql
-- sqlcl_snapshot src/database/halo/synonyms/temp_atc_data.sql:null:8fc5631a71eb233a0101e7bc77de4c2140683918:create

create or replace editionable synonym halo.temp_atc_data for halodb.vw_temp_atc_data;

