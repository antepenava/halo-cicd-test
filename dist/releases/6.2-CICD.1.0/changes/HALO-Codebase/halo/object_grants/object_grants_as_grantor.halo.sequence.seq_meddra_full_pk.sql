-- liquibase formatted sql
-- changeset HALO:1764246146063 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_meddra_full_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_meddra_full_pk.sql:null:b1e47050881578837b5f886219fe005d61ea3c8d:create

grant select on halo.seq_meddra_full_pk to halodb;

