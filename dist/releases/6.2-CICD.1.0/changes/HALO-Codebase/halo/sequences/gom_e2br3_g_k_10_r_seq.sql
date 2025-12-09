-- liquibase formatted sql
-- changeset HALO:1764328915499 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_e2br3_g_k_10_r_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_e2br3_g_k_10_r_seq.sql:null:e2810610e09c018516a5695e57c49fe394d641c2:create

create sequence halo.gom_e2br3_g_k_10_r_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

