-- liquibase formatted sql
-- changeset HALO:1764328915376 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_e2br3_e_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_e2br3_e_seq.sql:null:a690f4047a37a35cef1f5495a37a3c0e185c97b7:create

create sequence halo.gom_e2br3_e_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache noorder
nocycle nokeep noscale global;

