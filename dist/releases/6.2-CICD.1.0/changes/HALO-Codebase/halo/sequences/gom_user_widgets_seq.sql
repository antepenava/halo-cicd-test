-- liquibase formatted sql
-- changeset HALO:1764328919458 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_user_widgets_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_user_widgets_seq.sql:null:4da49c48cc525a0448400a3058281f95eb029eeb:create

create sequence halo.gom_user_widgets_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache noorder
nocycle nokeep noscale global;

