-- liquibase formatted sql
-- changeset HALO:1764328932897 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_users_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_users_pk.sql:null:7d8070e99dfce9788ecc5e7d0f2e63b00495b126:create

create sequence halo.seq_gom_users_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache order
nocycle nokeep noscale global;

