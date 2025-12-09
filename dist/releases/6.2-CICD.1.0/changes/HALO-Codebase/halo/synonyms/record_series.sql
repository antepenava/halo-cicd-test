-- liquibase formatted sql
-- changeset HALO:1764328999970 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\record_series.sql
-- sqlcl_snapshot src/database/halo/synonyms/record_series.sql:null:78972f9ea16508e9f372fdf1db61069792ff74dd:create

create or replace editionable synonym halo.record_series for halodb.vw_record_series;

