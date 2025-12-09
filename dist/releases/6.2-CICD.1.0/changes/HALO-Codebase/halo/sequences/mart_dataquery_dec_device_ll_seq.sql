-- liquibase formatted sql
-- changeset HALO:1764328920324 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\mart_dataquery_dec_device_ll_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/mart_dataquery_dec_device_ll_seq.sql:null:5c5957edcff1ca0d6152b141e26cfcd76695b1bf:create

create sequence halo.mart_dataquery_dec_device_ll_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache noorder nocycle nokeep noscale global;

