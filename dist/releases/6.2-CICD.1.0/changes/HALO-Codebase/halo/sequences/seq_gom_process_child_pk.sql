-- liquibase formatted sql
-- changeset HALO:1764328930490 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_process_child_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_process_child_pk.sql:null:020a8d2dbdb1dd8233dc6aa413fb5a72bfbd11ea:create

create sequence halo.seq_gom_process_child_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
order nocycle nokeep noscale global;

