-- liquibase formatted sql
-- changeset HALO:1764324615405 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.function.get_signal_open_fda_params.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.function.get_signal_open_fda_params.sql:null:fe74ea080efa1be2e400edf34edf806c6b7533b3:create

grant execute on halo.get_signal_open_fda_params to halodb;

-- grant execute on halo.get_signal_open_fda_params to utplsql3;

