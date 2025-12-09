-- liquibase formatted sql
-- changeset HALODB:1764246570511 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.table.imdrf_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.table.imdrf_delete_log.sql:null:a7a2669d4ec53a8e874ad0b8deb10d39ed75d967:create

grant select on halodb.imdrf_delete_log to halo;

