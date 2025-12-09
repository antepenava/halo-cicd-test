-- liquibase formatted sql
-- changeset HALO:1764328915548 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_e2br3_g_k_10_rseq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_e2br3_g_k_10_rseq.sql:null:0d6e3d20ca554417704eb216ff244bfdf9072150:create

create sequence halo.gom_e2br3_g_k_10_rseq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

