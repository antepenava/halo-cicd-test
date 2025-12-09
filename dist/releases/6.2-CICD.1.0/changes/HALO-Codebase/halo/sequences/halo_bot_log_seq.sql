-- liquibase formatted sql
-- changeset HALO:1764328920200 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\halo_bot_log_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/halo_bot_log_seq.sql:null:a7c500b73a2365433b833fdd764f3c9d0529cb0f:create

create sequence halo.halo_bot_log_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache noorder
nocycle nokeep noscale global;

