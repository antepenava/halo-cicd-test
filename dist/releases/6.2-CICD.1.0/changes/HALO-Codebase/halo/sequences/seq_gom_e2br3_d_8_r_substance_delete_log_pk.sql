-- liquibase formatted sql
-- changeset HALO:1764328926655 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_e2br3_d_8_r_substance_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_e2br3_d_8_r_substance_delete_log_pk.sql:null:0abc85b9588a5271fd38c92f00aff7c298612a9e:create

create sequence halo.seq_gom_e2br3_d_8_r_substance_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

