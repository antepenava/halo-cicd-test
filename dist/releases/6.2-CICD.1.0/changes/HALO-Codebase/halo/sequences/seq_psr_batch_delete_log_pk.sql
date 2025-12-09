-- liquibase formatted sql
-- changeset HALO:1764328950187 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_psr_batch_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_psr_batch_delete_log_pk.sql:null:fc8a06f9c3c1bdef9c13aa7411f374c9f8b124db:create

create sequence halo.seq_psr_batch_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
order nocycle nokeep noscale global;

