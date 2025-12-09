-- liquibase formatted sql
-- changeset HALO:1764328983485 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mart_dataquery_dec_device_frequencies.sql
-- sqlcl_snapshot src/database/halo/synonyms/mart_dataquery_dec_device_frequencies.sql:null:06ac43dc7f3ed0d413aadb46074cd767ebc2ecd9:create

create or replace editionable synonym halo.mart_dataquery_dec_device_frequencies for halodb.vw_mart_dataquery_dec_device_frequencies;

