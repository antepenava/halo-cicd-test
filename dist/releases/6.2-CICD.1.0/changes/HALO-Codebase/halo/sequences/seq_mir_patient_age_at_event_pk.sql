-- liquibase formatted sql
-- changeset HALO:1764328943009 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mir_patient_age_at_event_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mir_patient_age_at_event_pk.sql:null:417a13b6d9d1c4ce3af7518d7668829d52be5d30:create

create sequence halo.seq_mir_patient_age_at_event_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache noorder nocycle nokeep noscale global;

