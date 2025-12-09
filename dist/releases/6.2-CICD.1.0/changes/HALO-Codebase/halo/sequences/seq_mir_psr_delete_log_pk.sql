-- liquibase formatted sql
-- changeset HALO:1764328943456 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mir_psr_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mir_psr_delete_log_pk.sql:null:4f87554b59c1fcebe15d70dcf0c96f80b095e769:create

create sequence halo.seq_mir_psr_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
order nocycle nokeep noscale global;

