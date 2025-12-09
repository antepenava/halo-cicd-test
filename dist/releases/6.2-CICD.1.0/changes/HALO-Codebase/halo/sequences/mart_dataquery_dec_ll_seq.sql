-- liquibase formatted sql
-- changeset HALO:1764328920451 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\mart_dataquery_dec_ll_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/mart_dataquery_dec_ll_seq.sql:null:6ff14d297ab523ed5b36a5420158526701099b09:create

create sequence halo.mart_dataquery_dec_ll_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

