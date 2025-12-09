-- liquibase formatted sql
-- changeset HALO:1764246147031 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_meddra_release_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_meddra_release_pk.sql:null:1abc4354ac3f80d16204af2e6b6dd279fe76e912:create

grant select on halo.seq_meddra_release_pk to halodb;

