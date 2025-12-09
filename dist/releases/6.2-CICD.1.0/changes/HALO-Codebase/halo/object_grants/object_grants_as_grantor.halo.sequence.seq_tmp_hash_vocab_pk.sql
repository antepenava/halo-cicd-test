-- liquibase formatted sql
-- changeset HALO:1764324666986 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_tmp_hash_vocab_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_tmp_hash_vocab_pk.sql:null:cce953b752091e7829335bf246c3926eef31caa2:create

grant alter on halo.seq_tmp_hash_vocab_pk to halodb;

grant select on halo.seq_tmp_hash_vocab_pk to halodb;

-- grant select on halo.seq_tmp_hash_vocab_pk to insiferoot;

