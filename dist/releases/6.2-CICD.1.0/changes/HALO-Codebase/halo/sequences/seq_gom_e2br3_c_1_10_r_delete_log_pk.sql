-- liquibase formatted sql
-- changeset HALO:1764328925676 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_e2br3_c_1_10_r_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_e2br3_c_1_10_r_delete_log_pk.sql:null:f11789a38f2b220784e8ad25e151ca9a0c78818c:create

create sequence halo.seq_gom_e2br3_c_1_10_r_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

