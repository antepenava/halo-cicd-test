-- liquibase formatted sql
-- changeset HALO:1764324626490 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.procedure.get_audit_values.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.procedure.get_audit_values.sql:null:272d85886e21f053a7181d81f8969b0571684b51:create

grant debug on halo.get_audit_values to halodb;

grant execute on halo.get_audit_values to halodb;

-- grant execute on halo.get_audit_values to insiferoot;

-- grant execute on halo.get_audit_values to utplsql3;

