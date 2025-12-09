-- liquibase formatted sql
-- changeset HALO:1764328913333 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_capa_x_group_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_capa_x_group_seq.sql:null:6cdb2321aa7bfcea4aceee4859e3e65a8e33e36c:create

create sequence halo.gom_capa_x_group_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache noorder
nocycle nokeep noscale global;

