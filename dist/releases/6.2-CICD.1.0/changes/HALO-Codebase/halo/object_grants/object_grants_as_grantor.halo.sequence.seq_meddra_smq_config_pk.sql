-- liquibase formatted sql
-- changeset HALO:1764324658089 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_meddra_smq_config_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_meddra_smq_config_pk.sql:null:90a07cf8a9034bb47ed999684e9fdd8b6aa35f5a:create

grant alter on halo.seq_meddra_smq_config_pk to halodb;

grant select on halo.seq_meddra_smq_config_pk to halodb;

-- grant select on halo.seq_meddra_smq_config_pk to insiferoot;

