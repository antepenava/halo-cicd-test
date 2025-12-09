-- liquibase formatted sql
-- changeset HALO:1764328926840 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_e2br3_d_9_4_r_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_e2br3_d_9_4_r_delete_log_pk.sql:null:b5d79be6550c9ad3dc9bf5ed149024157d89e7c0:create

create sequence halo.seq_gom_e2br3_d_9_4_r_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

