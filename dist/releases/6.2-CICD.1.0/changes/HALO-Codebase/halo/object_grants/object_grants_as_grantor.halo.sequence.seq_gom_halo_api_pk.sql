-- liquibase formatted sql
-- changeset HALO:1764246141824 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_gom_halo_api_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_gom_halo_api_pk.sql:null:5da6bbd58a3ce4391b22eae01a8c2c6fc1e9816d:create

grant select on halo.seq_gom_halo_api_pk to halodb;

