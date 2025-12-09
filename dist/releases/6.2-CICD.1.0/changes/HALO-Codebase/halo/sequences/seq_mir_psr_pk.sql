-- liquibase formatted sql
-- changeset HALO:1764328943802 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mir_psr_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mir_psr_pk.sql:null:a3c03df717723106866a37a6e90674f8b4919899:create

create sequence halo.seq_mir_psr_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache noorder
nocycle nokeep noscale global;

