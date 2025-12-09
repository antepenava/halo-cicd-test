-- liquibase formatted sql
-- changeset HALO:1764328922132 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gmdn_ct_x_term_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gmdn_ct_x_term_delete_log_pk.sql:null:3ea76f0cc51d9e17320dae1e77572be8b0d50ea6:create

create sequence halo.seq_gmdn_ct_x_term_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

