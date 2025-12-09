-- liquibase formatted sql
-- changeset HALO:1764328978428 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_user_other_organizations_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_user_other_organizations_delete_log.sql:null:ec69739a295b40932f862d96ea399e67b3100b82:create

create or replace editionable synonym halo.gom_user_other_organizations_delete_log for halodb.vw_gom_user_other_organizations_delete_log
;

