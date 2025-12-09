-- liquibase formatted sql
-- changeset HALO:1764324621317 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.function.gom_send_mfa_code.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.function.gom_send_mfa_code.sql:null:efebe6c3146aa02879119cbb9f815a38875181cf:create

grant execute on halo.gom_send_mfa_code to halodb;

-- grant execute on halo.gom_send_mfa_code to insiferoot;

-- grant execute on halo.gom_send_mfa_code to utplsql3;

