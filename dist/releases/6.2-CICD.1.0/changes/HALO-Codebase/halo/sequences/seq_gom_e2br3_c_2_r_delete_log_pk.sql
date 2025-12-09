-- liquibase formatted sql
-- changeset HALO:1764328925872 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_e2br3_c_2_r_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_e2br3_c_2_r_delete_log_pk.sql:null:e6ffbf86cd33e4ef104301f49ee2bbd6458a278e:create

create sequence halo.seq_gom_e2br3_c_2_r_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

