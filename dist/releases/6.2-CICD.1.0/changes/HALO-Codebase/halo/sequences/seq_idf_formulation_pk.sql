-- liquibase formatted sql
-- changeset HALO:1764328934201 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_idf_formulation_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_idf_formulation_pk.sql:null:e69a15e4f2d8b78687cca555df14f2ddb6fc580c:create

create sequence halo.seq_idf_formulation_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
order nocycle nokeep noscale global;

