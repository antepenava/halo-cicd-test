-- liquibase formatted sql
-- changeset HALO:1764328926245 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_e2br3_d_10_7_1_r_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_e2br3_d_10_7_1_r_delete_log_pk.sql:null:7b4fd79ea5b1fbb3847fbb2b0f53a5c984748499:create

create sequence halo.seq_gom_e2br3_d_10_7_1_r_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

