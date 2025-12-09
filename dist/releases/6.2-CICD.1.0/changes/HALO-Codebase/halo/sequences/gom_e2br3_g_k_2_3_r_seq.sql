-- liquibase formatted sql
-- changeset HALO:1764328915605 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_e2br3_g_k_2_3_r_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_e2br3_g_k_2_3_r_seq.sql:null:844c05e12b71669db74a75580428b855833592a5:create

create sequence halo.gom_e2br3_g_k_2_3_r_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

