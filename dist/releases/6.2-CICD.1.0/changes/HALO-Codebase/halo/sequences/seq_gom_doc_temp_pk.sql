-- liquibase formatted sql
-- changeset HALO:1764328925146 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_doc_temp_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_doc_temp_pk.sql:null:8c596abe5308098da024210646fa86b14334b9d3:create

create sequence halo.seq_gom_doc_temp_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache order
nocycle nokeep noscale global;

