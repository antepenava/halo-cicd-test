-- liquibase formatted sql
-- changeset HALO:1764324626201 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.procedure.data_load_source.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.procedure.data_load_source.sql:null:57611381433b6860d7f9c834613823c212fc16bd:create

grant execute on halo.data_load_source to halodb;

-- grant execute on halo.data_load_source to insiferoot;

-- grant execute on halo.data_load_source to utplsql3;

