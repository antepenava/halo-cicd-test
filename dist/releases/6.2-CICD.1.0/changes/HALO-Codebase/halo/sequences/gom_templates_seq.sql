-- liquibase formatted sql
-- changeset HALO:1764328919078 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_templates_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_templates_seq.sql:null:9677aaff5cab8117c342e94f8ed8f0d0cfc76f2c:create

create sequence halo.gom_templates_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache noorder
nocycle nokeep noscale global;

