-- liquibase formatted sql
-- changeset HALODB:1764246571260 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.table.whodd_b_dsource_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.table.whodd_b_dsource_delete_log.sql:null:0bce5e9d64efb8552eccf1e69b5eebdd44f6374d:create

grant select on halodb.whodd_b_dsource_delete_log to halo;

