-- liquibase formatted sql
-- changeset HALO:1764328912869 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_attachments_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_attachments_seq.sql:null:9082cbd0d8f820de19e67aaad4159d6e4b4a7873:create

create sequence halo.gom_attachments_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache noorder
nocycle nokeep noscale global;

