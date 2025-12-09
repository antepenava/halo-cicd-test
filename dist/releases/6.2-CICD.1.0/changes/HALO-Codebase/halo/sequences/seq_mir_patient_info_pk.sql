-- liquibase formatted sql
-- changeset HALO:1764328943261 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mir_patient_info_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mir_patient_info_pk.sql:null:a7d18f37a06511dc3e724a86ba5ff6192ee2dcfd:create

create sequence halo.seq_mir_patient_info_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

