-- liquibase formatted sql
-- changeset HALO:1764328925743 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_e2br3_c_1_6_1_r_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_e2br3_c_1_6_1_r_delete_log_pk.sql:null:66ad839d81e9f7d486173e00fb802e93c42d3e3d:create

create sequence halo.seq_gom_e2br3_c_1_6_1_r_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

