-- liquibase formatted sql
-- changeset HALO:1764246145976 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_mart_import_fail.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_mart_import_fail.sql:null:fde1e4dbc2794d9cee3202637aa6b416f5088395:create

grant select on halo.seq_mart_import_fail to halodb;

