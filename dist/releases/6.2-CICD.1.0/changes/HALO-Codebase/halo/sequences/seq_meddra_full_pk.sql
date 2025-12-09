-- liquibase formatted sql
-- changeset HALO:1764328935007 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_meddra_full_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_meddra_full_pk.sql:null:a0522d5b27783205004343dbe0b01d462681afba:create

create sequence halo.seq_meddra_full_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache order
nocycle nokeep noscale global;

