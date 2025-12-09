-- liquibase formatted sql
-- changeset HALO:1764328920388 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\mart_dataquery_dec_drug_frequencies_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/mart_dataquery_dec_drug_frequencies_seq.sql:null:e6678389e5de6a1b13a0c5f601798f173be0a0b2:create

create sequence halo.mart_dataquery_dec_drug_frequencies_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache noorder nocycle nokeep noscale global;

