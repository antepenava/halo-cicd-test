-- liquibase formatted sql
-- changeset HALO:1764328950878 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_translations_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_translations_pk.sql:null:764d11dedce1f69eb24cdfa165a7f45ca0aee719:create

create sequence halo.seq_translations_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache order
nocycle nokeep noscale global;

