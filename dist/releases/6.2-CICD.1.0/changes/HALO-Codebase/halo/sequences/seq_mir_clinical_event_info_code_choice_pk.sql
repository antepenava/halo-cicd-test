-- liquibase formatted sql
-- changeset HALO:1764328939724 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mir_clinical_event_info_code_choice_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mir_clinical_event_info_code_choice_pk.sql:null:a275b07a9fc6a35d5f6f2d62943faf0b095f3758:create

create sequence halo.seq_mir_clinical_event_info_code_choice_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache noorder nocycle nokeep noscale global;

