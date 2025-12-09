-- liquibase formatted sql
-- changeset HALO:1764328942180 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mir_mfr_inv_code_choice_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mir_mfr_inv_code_choice_pk.sql:null:35915f5272125f7765cf20d73b0d5b62d7c819a1:create

create sequence halo.seq_mir_mfr_inv_code_choice_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache noorder nocycle nokeep noscale global;

