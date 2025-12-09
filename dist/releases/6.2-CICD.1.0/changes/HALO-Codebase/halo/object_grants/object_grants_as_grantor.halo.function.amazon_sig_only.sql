-- liquibase formatted sql
-- changeset HALO:1764324613987 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.function.amazon_sig_only.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.function.amazon_sig_only.sql:null:17f2e66a0e01fa67e65fc9b673873823e0a72d02:create

grant execute on halo.amazon_sig_only to halodb;

-- grant execute on halo.amazon_sig_only to insiferoot;

-- grant execute on halo.amazon_sig_only to utplsql3;

