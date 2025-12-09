-- liquibase formatted sql
-- changeset HALO:1764324626389 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.procedure.get_audit_label.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.procedure.get_audit_label.sql:null:c023be1c4a7ae4b0a6192974a79e4d8685dc1fa9:create

grant execute on halo.get_audit_label to halodb;

-- grant execute on halo.get_audit_label to insiferoot;

-- grant execute on halo.get_audit_label to utplsql3;

