-- liquibase formatted sql
-- changeset HALO:1764324635546 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.procedure.gom_process_acks.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.procedure.gom_process_acks.sql:null:63929ff2fa9cb0145d2f0e0dd2b53f840c017eda:create

grant execute on halo.gom_process_acks to halodb;

-- grant execute on halo.gom_process_acks to insiferoot;

-- grant execute on halo.gom_process_acks to utplsql3;

