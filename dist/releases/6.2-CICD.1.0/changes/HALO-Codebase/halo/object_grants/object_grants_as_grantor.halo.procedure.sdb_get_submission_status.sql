-- liquibase formatted sql
-- changeset HALO:1764324640793 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.procedure.sdb_get_submission_status.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.procedure.sdb_get_submission_status.sql:null:614e4acfb1386b3aece6215473d17c178ddf7b57:create

grant execute on halo.sdb_get_submission_status to halodb;

-- grant execute on halo.sdb_get_submission_status to insiferoot;

-- grant execute on halo.sdb_get_submission_status to utplsql3;

