-- liquibase formatted sql
-- changeset HALO:1764328943199 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mir_patient_info_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mir_patient_info_delete_log_pk.sql:null:7a756be29727c21d5f55ff74c6aa925ddc7fcf31:create

create sequence halo.seq_mir_patient_info_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

