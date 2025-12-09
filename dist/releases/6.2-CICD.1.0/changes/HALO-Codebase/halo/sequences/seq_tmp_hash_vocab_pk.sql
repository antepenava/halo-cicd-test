-- liquibase formatted sql
-- changeset HALO:1764328950698 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_tmp_hash_vocab_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_tmp_hash_vocab_pk.sql:null:bbb5eecdda0bf784f195c129e7377544cc72ba44:create

create sequence halo.seq_tmp_hash_vocab_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

