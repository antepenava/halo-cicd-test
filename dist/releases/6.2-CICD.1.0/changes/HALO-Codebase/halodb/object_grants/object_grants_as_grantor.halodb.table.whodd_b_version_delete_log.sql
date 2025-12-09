-- liquibase formatted sql
-- changeset HALODB:1764246571486 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.table.whodd_b_version_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.table.whodd_b_version_delete_log.sql:null:6ae7f00a39cad4a75436e2b6f6c3faff52a70e6b:create

grant select on halodb.whodd_b_version_delete_log to halo;

