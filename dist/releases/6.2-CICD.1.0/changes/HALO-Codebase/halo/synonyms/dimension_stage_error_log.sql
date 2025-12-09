-- liquibase formatted sql
-- changeset HALO:1764328960252 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\dimension_stage_error_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/dimension_stage_error_log.sql:null:873791c4a9da7555ca8fd429e54589c3e3632c34:create

create or replace editionable synonym halo.dimension_stage_error_log for halodb.vw_dimension_stage_error_log;

