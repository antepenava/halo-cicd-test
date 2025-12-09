-- liquibase formatted sql
-- changeset HALO:1764329001788 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\temp_whodd_data.sql
-- sqlcl_snapshot src/database/halo/synonyms/temp_whodd_data.sql:null:5660bbf20d81019d167d007b36dad7ddc6231430:create

create or replace editionable synonym halo.temp_whodd_data for halodb.vw_temp_whodd_data;

