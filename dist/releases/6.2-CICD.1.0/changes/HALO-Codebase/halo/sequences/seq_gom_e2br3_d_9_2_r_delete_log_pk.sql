-- liquibase formatted sql
-- changeset HALO:1764328926778 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_e2br3_d_9_2_r_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_e2br3_d_9_2_r_delete_log_pk.sql:null:a1fc6cd2fb037aa56fdd3193ea43ee739316cf21:create

create sequence halo.seq_gom_e2br3_d_9_2_r_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

