-- liquibase formatted sql
-- changeset HALO:1764328943988 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mir_sae_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mir_sae_delete_log_pk.sql:null:3ffe48a834cadd5ad1c658ad4325c318d83264ab:create

create sequence halo.seq_mir_sae_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
order nocycle nokeep noscale global;

