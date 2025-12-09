-- liquibase formatted sql
-- changeset HALO:1764328943535 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mir_psr_id_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mir_psr_id_delete_log_pk.sql:null:473c329fd5a4ffddcb1788791f95cb2e5b41e436:create

create sequence halo.seq_mir_psr_id_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
order nocycle nokeep noscale global;

