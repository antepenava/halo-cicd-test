-- liquibase formatted sql
-- changeset HALO:1764328933962 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_idf_drug_en_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_idf_drug_en_pk.sql:null:4ae6b19013bbbeeaa4b7c59146d87ede2002775b:create

create sequence halo.seq_idf_drug_en_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache order
nocycle nokeep noscale global;

