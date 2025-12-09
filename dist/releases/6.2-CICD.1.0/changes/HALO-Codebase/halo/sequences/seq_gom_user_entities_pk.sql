-- liquibase formatted sql
-- changeset HALO:1764328932521 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_user_entities_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_user_entities_pk.sql:null:4c796154a5f941fb49135e7eb2cec548e5cd88a3:create

create sequence halo.seq_gom_user_entities_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
order nocycle nokeep noscale global;

