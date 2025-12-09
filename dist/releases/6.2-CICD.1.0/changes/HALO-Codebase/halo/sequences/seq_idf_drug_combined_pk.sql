-- liquibase formatted sql
-- changeset HALO:1764328933839 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_idf_drug_combined_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_idf_drug_combined_pk.sql:null:b7ccea3a716a524102d3bb87ef477841027a5240:create

create sequence halo.seq_idf_drug_combined_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
order nocycle nokeep noscale global;

