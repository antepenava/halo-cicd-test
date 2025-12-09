-- liquibase formatted sql
-- changeset HALO:1764328926903 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_e2br3_d_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_e2br3_d_delete_log_pk.sql:null:171e48d154e6484b2313664f12f4bf09ee197d31:create

create sequence halo.seq_gom_e2br3_d_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

