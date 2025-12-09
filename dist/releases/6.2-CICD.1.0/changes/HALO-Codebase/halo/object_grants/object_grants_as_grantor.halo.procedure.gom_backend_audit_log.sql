-- liquibase formatted sql
-- changeset HALO:1764324628506 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.procedure.gom_backend_audit_log.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.procedure.gom_backend_audit_log.sql:null:c72cdb0445bce8cd3125d7ebc0b0eb738da6d1a2:create

grant execute on halo.gom_backend_audit_log to halodb;

-- grant execute on halo.gom_backend_audit_log to insiferoot;

-- grant execute on halo.gom_backend_audit_log to utplsql3;

