-- liquibase formatted sql
-- changeset HALO:1764324666944 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_tmp_hash_inputs_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_tmp_hash_inputs_pk.sql:null:00db78c18ac4c3448d634b5c11893674cf51190b:create

grant alter on halo.seq_tmp_hash_inputs_pk to halodb;

grant select on halo.seq_tmp_hash_inputs_pk to halodb;

-- grant select on halo.seq_tmp_hash_inputs_pk to insiferoot;

