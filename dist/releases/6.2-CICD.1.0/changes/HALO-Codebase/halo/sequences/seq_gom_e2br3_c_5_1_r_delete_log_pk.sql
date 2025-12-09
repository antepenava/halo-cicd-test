-- liquibase formatted sql
-- changeset HALO:1764328925996 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_e2br3_c_5_1_r_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_e2br3_c_5_1_r_delete_log_pk.sql:null:904d9243e4deaf2d16168cd05c898ee110a7a1d5:create

create sequence halo.seq_gom_e2br3_c_5_1_r_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

