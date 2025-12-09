-- liquibase formatted sql
-- changeset HALO:1764328925935 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_e2br3_c_4_r_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_e2br3_c_4_r_delete_log_pk.sql:null:879f7bc2f2d3b611e0ddc99622f0a866dac1723d:create

create sequence halo.seq_gom_e2br3_c_4_r_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

