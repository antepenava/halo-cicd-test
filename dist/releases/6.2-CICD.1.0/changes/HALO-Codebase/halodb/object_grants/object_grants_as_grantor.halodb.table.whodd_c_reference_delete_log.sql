-- liquibase formatted sql
-- changeset HALODB:1764246571924 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.table.whodd_c_reference_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.table.whodd_c_reference_delete_log.sql:null:c1ba5a526ce77371f4a86b0a496eaf837b60ba61:create

grant select on halodb.whodd_c_reference_delete_log to halo;

