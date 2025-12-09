-- liquibase formatted sql
-- changeset HALO:1764328912387 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\form_master_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/form_master_seq.sql:null:4fc4a177c62a800f26adae012dd64c1e9e03d136:create

create sequence halo.form_master_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache noorder
nocycle nokeep noscale global;

