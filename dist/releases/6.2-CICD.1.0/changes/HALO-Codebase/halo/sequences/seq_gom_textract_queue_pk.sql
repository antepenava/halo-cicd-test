-- liquibase formatted sql
-- changeset HALO:1764328932479 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_textract_queue_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_textract_queue_pk.sql:null:d2b1472f9ef944915a2e178455f4363293d7cf81:create

create sequence halo.seq_gom_textract_queue_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
order nocycle nokeep noscale global;

