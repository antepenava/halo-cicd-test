-- liquibase formatted sql
-- changeset HALO:1764324624060 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.package_spec.auditing.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.package_spec.auditing.sql:null:2e3f92491206285278ee9abc6cc974fb89c59839:create

grant execute on halo.auditing to halodb;

-- grant execute on halo.auditing to insiferoot;

-- grant execute on halo.auditing to utplsql3;

