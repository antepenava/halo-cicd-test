-- liquibase formatted sql
-- changeset HALO:1764328941548 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mir_fsca_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mir_fsca_delete_log_pk.sql:null:737c71c142b3f89a0719275dfe33f6eeb77ae5f5:create

create sequence halo.seq_mir_fsca_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
order nocycle nokeep noscale global;

