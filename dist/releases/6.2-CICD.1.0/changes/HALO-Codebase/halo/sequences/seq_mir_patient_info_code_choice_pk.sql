-- liquibase formatted sql
-- changeset HALO:1764328943138 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mir_patient_info_code_choice_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mir_patient_info_code_choice_pk.sql:null:7047ace353353c0b214bda85969c1dc24f697ce2:create

create sequence halo.seq_mir_patient_info_code_choice_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache noorder nocycle nokeep noscale global;

