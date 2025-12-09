-- liquibase formatted sql
-- changeset HALODB:1764246572422 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.table.whodd_sdg_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.table.whodd_sdg_delete_log.sql:null:414c4d7248feb1ff86f1cd87f58373db6f5b832c:create

grant select on halodb.whodd_sdg_delete_log to halo;

