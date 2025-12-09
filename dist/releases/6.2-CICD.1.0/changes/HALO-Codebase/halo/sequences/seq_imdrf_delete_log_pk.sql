-- liquibase formatted sql
-- changeset HALO:1764328934367 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_imdrf_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_imdrf_delete_log_pk.sql:null:6ce983c9d84ba537d5e7fdb04aff3cdef079971a:create

create sequence halo.seq_imdrf_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
order nocycle nokeep noscale global;

