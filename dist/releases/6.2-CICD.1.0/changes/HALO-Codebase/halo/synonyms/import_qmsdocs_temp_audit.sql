-- liquibase formatted sql
-- changeset HALO:1764328982926 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\import_qmsdocs_temp_audit.sql
-- sqlcl_snapshot src/database/halo/synonyms/import_qmsdocs_temp_audit.sql:null:1f8bbfdca3c14f19425e829dfeef4cda564f992a:create

create or replace editionable synonym halo.import_qmsdocs_temp_audit for halodb.vw_import_qmsdocs_temp_audit;

