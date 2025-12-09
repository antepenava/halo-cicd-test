-- liquibase formatted sql
-- changeset HALO:1764324623872 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.function.random_uuid.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.function.random_uuid.sql:null:55654f505ed73e1ddbc724635ed326d500ed9478:create

grant execute on halo.random_uuid to halodb;

-- grant execute on halo.random_uuid to insiferoot;

-- grant execute on halo.random_uuid to utplsql3;

