-- liquibase formatted sql
-- changeset HALO:1764328926119 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_e2br3_c_x_references_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_e2br3_c_x_references_delete_log_pk.sql:null:e74715d9b5fc099e240742232d8daab362444c21:create

create sequence halo.seq_gom_e2br3_c_x_references_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

