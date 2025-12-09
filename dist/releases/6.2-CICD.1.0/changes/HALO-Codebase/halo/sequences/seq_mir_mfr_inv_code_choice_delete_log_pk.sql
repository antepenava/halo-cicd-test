-- liquibase formatted sql
-- changeset HALO:1764328942116 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mir_mfr_inv_code_choice_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mir_mfr_inv_code_choice_delete_log_pk.sql:null:d55c874c0653b771e0177ba9cc9f49f5a2701a13:create

create sequence halo.seq_mir_mfr_inv_code_choice_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

