-- liquibase formatted sql
-- changeset HALO:1764328950290 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_sae_batch_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_sae_batch_delete_log_pk.sql:null:48ca366a5666475d5b9662682e1d08c22b0173f9:create

create sequence halo.seq_sae_batch_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
order nocycle nokeep noscale global;

