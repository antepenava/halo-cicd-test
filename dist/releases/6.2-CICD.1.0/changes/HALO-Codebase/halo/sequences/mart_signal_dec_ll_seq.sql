-- liquibase formatted sql
-- changeset HALO:1764328920525 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\mart_signal_dec_ll_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/mart_signal_dec_ll_seq.sql:null:a261898b7b9191398e012b339d0c5f122d621c83:create

create sequence halo.mart_signal_dec_ll_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

