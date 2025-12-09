-- liquibase formatted sql
-- changeset HALO:1764328950025 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mq_message_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mq_message_pk.sql:null:254f39c15608ef4ca70d70fe5bb798e2cc717c3c:create

create sequence halo.seq_mq_message_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ cache 20 noorder
nocycle nokeep noscale global;

