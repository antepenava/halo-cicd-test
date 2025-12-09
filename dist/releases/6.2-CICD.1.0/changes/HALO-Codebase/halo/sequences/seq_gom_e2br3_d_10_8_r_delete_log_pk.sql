-- liquibase formatted sql
-- changeset HALO:1764328926312 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_e2br3_d_10_8_r_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_e2br3_d_10_8_r_delete_log_pk.sql:null:76cb88aab4df0905d71215b2098ba828d2247142:create

create sequence halo.seq_gom_e2br3_d_10_8_r_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

