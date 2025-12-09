-- liquibase formatted sql
-- changeset HALO:1764328926516 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_e2br3_d_7_1_r_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_e2br3_d_7_1_r_delete_log_pk.sql:null:7a815e150159381dfd2f9b31840963c8b2f103e1:create

create sequence halo.seq_gom_e2br3_d_7_1_r_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

