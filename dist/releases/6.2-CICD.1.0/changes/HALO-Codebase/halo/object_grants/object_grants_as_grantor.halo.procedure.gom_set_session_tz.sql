-- liquibase formatted sql
-- changeset HALO:1764324637742 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.procedure.gom_set_session_tz.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.procedure.gom_set_session_tz.sql:null:054a23030042bdbf0ded750545ea33d4ef927caa:create

grant execute on halo.gom_set_session_tz to halodb;

-- grant execute on halo.gom_set_session_tz to insiferoot;

-- grant execute on halo.gom_set_session_tz to utplsql3;

