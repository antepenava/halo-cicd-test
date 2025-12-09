-- liquibase formatted sql
-- changeset HALO:1764328943073 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mir_patient_info_code_choice_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mir_patient_info_code_choice_delete_log_pk.sql:null:5ec3185250180f5905feaa109336549188d8ecf0:create

create sequence halo.seq_mir_patient_info_code_choice_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

