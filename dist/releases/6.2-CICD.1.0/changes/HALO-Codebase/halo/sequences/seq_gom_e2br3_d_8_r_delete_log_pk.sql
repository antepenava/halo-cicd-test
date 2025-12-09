-- liquibase formatted sql
-- changeset HALO:1764328926589 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_e2br3_d_8_r_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_e2br3_d_8_r_delete_log_pk.sql:null:397003a83ffc9107eed2db0fdeb6edb0ec3fc2a2:create

create sequence halo.seq_gom_e2br3_d_8_r_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

