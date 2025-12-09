-- liquibase formatted sql
-- changeset HALO:1764328915823 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_e2br3_g_k_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_e2br3_g_k_seq.sql:null:b99ef02017639b4bdc2232fd0caa700984d651db:create

create sequence halo.gom_e2br3_g_k_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache noorder
nocycle nokeep noscale global;

