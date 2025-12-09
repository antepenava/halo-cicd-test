-- liquibase formatted sql
-- changeset HALO:1764328939992 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mir_contact_info_reporter_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mir_contact_info_reporter_pk.sql:null:d504e56cb6ce91b09aaac18aadd974ecece85cab:create

create sequence halo.seq_mir_contact_info_reporter_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache noorder nocycle nokeep noscale global;

