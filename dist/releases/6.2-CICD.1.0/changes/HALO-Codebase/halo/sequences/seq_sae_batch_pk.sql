-- liquibase formatted sql
-- changeset HALO:1764328950346 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_sae_batch_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_sae_batch_pk.sql:null:bfc585d4ad8b8dba84dbe95cb7271b8b4ae2ab1d:create

create sequence halo.seq_sae_batch_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache noorder
nocycle nokeep noscale global;

