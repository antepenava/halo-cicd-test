-- liquibase formatted sql
-- changeset HALO:1764328936853 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_meddra_seq_hlt_pref_comp_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_meddra_seq_hlt_pref_comp_pk.sql:null:8719150568f3079bfc198c14368a9f6e0ec31a02:create

create sequence halo.seq_meddra_seq_hlt_pref_comp_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

