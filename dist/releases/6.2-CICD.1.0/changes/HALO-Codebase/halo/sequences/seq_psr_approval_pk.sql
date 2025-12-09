-- liquibase formatted sql
-- changeset HALO:1764328950133 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_psr_approval_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_psr_approval_pk.sql:null:0b34711180dfb2d377319dab24c42bf97f626715:create

create sequence halo.seq_psr_approval_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache noorder
nocycle nokeep noscale global;

