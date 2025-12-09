-- liquibase formatted sql
-- changeset HALO:1764328960176 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\dimension_refresh.sql
-- sqlcl_snapshot src/database/halo/synonyms/dimension_refresh.sql:null:a73a65fdd06b88c259f659663e3eb130c360fbef:create

create or replace editionable synonym halo.dimension_refresh for halodb.vw_dimension_refresh;

