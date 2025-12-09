-- liquibase formatted sql
-- changeset HALODB:1764246572391 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.table.whodd_sdg_content_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.table.whodd_sdg_content_delete_log.sql:null:caec66620046586e7c98ddcb6e08775c4c4a0d1c:create

grant select on halodb.whodd_sdg_content_delete_log to halo;

