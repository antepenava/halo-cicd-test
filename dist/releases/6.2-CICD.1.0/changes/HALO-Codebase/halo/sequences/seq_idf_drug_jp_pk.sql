-- liquibase formatted sql
-- changeset HALO:1764328934078 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_idf_drug_jp_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_idf_drug_jp_pk.sql:null:bea6c66effea11d2d5fee73b13ebd0240c8e9256:create

create sequence halo.seq_idf_drug_jp_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache order
nocycle nokeep noscale global;

