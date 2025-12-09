-- liquibase formatted sql
-- changeset HALO:1764328973573 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_orgentities_temp_audit.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_orgentities_temp_audit.sql:null:ba46bb1ec725f5f1b3c2672700ca482ea0fce20c:create

create or replace editionable synonym halo.gom_orgentities_temp_audit for halodb.vw_gom_orgentities_temp_audit;

