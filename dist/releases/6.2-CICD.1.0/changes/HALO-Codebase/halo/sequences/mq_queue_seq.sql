-- liquibase formatted sql
-- changeset HALO:1764328920590 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\mq_queue_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/mq_queue_seq.sql:null:75aab67f0d0715f26d55d6bbd036b28c56a445f1:create

create sequence halo.mq_queue_seq minvalue 1 maxvalue 999999999999999999999999999 increment by 1 /* start with n */ nocache noorder nocycle
nokeep noscale global;

