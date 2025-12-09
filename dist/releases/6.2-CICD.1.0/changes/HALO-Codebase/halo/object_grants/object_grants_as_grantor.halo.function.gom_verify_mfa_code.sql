-- liquibase formatted sql
-- changeset HALO:1764324622823 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.function.gom_verify_mfa_code.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.function.gom_verify_mfa_code.sql:null:4bfb0e85c561283dcae59da217c5eff2e262e6a4:create

grant execute on halo.gom_verify_mfa_code to halodb;

-- grant execute on halo.gom_verify_mfa_code to insiferoot;

-- grant execute on halo.gom_verify_mfa_code to utplsql3;

