-- liquibase formatted sql
-- changeset HALO:1764328936700 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_meddra_seq_hlgt_pref_term_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_meddra_seq_hlgt_pref_term_pk.sql:null:5436aa3d4ef9e6e58a0f07e91b05de838fc9fb54:create

create sequence halo.seq_meddra_seq_hlgt_pref_term_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

