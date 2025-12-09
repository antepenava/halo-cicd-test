-- liquibase formatted sql
-- changeset HALO:1764328930800 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_process_master_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_process_master_pk.sql:null:779fa43a3aa31b3f5881a73ac7be5bdc1c114f04:create

create sequence halo.seq_gom_process_master_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
order nocycle nokeep noscale global;

