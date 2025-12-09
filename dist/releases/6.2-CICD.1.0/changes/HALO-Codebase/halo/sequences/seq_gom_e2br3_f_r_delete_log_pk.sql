-- liquibase formatted sql
-- changeset HALO:1764328927222 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_e2br3_f_r_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_e2br3_f_r_delete_log_pk.sql:null:d155d197c7090e86d2d2f5236c66598abd3e577a:create

create sequence halo.seq_gom_e2br3_f_r_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

