-- liquibase formatted sql
-- changeset HALO:1764324640305 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.procedure.gom_write_log.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.procedure.gom_write_log.sql:null:a32a652debb337e96859b32ae03eb5a8a2938ff2:create

grant execute on halo.gom_write_log to halodb;

-- grant execute on halo.gom_write_log to insiferoot;

-- grant execute on halo.gom_write_log to utplsql3;

