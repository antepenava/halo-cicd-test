-- liquibase formatted sql
-- changeset HALO:1764328960049 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\dimension_execution_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/dimension_execution_log.sql:null:ca8bb60441c35595997de6d4c63a36fe7ef244c2:create

create or replace editionable synonym halo.dimension_execution_log for halodb.vw_dimension_execution_log;

