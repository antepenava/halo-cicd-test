-- liquibase formatted sql
-- changeset HALO:1764324658166 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_meddra_smq_content_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_meddra_smq_content_pk.sql:null:b0ec5e7a2665966c28506f570393f19802ada11a:create

grant alter on halo.seq_meddra_smq_content_pk to halodb;

grant select on halo.seq_meddra_smq_content_pk to halodb;

-- grant select on halo.seq_meddra_smq_content_pk to insiferoot;

