-- liquibase formatted sql
-- changeset HALO:1764246139198 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_gom_data_load_history_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_gom_data_load_history_pk.sql:null:b80be0d44c3b65c4ec19e9a28c9db7ae9b3c44b5:create

grant select on halo.seq_gom_data_load_history_pk to halodb;

