-- liquibase formatted sql
-- changeset HALO:1764328960114 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\dimension_import_failure.sql
-- sqlcl_snapshot src/database/halo/synonyms/dimension_import_failure.sql:null:353496613999129c6008096aaf734a28ebe1cdcc:create

create or replace editionable synonym halo.dimension_import_failure for halodb.vw_dimension_import_failure;

