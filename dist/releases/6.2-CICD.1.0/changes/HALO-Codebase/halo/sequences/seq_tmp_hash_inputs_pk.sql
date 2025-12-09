-- liquibase formatted sql
-- changeset HALO:1764328950640 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_tmp_hash_inputs_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_tmp_hash_inputs_pk.sql:null:177185d24f48b789bc8f44e2e6ac1e04134f0870:create

create sequence halo.seq_tmp_hash_inputs_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

