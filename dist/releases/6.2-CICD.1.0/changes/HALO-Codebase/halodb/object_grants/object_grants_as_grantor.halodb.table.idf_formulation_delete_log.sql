-- liquibase formatted sql
-- changeset HALODB:1764246570446 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.table.idf_formulation_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.table.idf_formulation_delete_log.sql:null:381a1b80330e88523cbc4cf1f560a11e553817b8:create

grant select on halodb.idf_formulation_delete_log to halo;

