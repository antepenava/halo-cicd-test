-- liquibase formatted sql
-- changeset HALO:1764328983423 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mart_dataquery_case_series.sql
-- sqlcl_snapshot src/database/halo/synonyms/mart_dataquery_case_series.sql:null:b261ca32802d74918a12248ed37718bd9d250865:create

create or replace editionable synonym halo.mart_dataquery_case_series for halodb.vw_mart_dataquery_case_series;

