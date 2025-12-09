-- liquibase formatted sql
-- changeset HALO:1764328921054 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_ack_message_id.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_ack_message_id.sql:null:0b03020cdd3349798dd69ad83134d2643b628ddb:create

create sequence halo.seq_ack_message_id minvalue 100100000 maxvalue 999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

