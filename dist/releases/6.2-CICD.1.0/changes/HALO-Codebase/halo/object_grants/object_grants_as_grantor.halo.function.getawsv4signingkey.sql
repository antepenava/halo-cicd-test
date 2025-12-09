-- liquibase formatted sql
-- changeset HALO:1764324615696 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.function.getawsv4signingkey.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.function.getawsv4signingkey.sql:null:93c009d319ac378657102e590a32e38562799d5c:create

grant execute on halo.getawsv4signingkey to halodb;

-- grant execute on halo.getawsv4signingkey to insiferoot;

-- grant execute on halo.getawsv4signingkey to utplsql3;

