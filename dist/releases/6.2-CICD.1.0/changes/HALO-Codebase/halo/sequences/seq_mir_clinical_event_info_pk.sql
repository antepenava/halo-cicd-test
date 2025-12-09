-- liquibase formatted sql
-- changeset HALO:1764328939867 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mir_clinical_event_info_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mir_clinical_event_info_pk.sql:null:5e299ac57e42436f795b40119df524bb9c2ea4b9:create

create sequence halo.seq_mir_clinical_event_info_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache noorder nocycle nokeep noscale global;

