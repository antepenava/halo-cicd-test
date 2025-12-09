-- liquibase formatted sql
-- changeset HALO:1764328912586 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_activity_reg_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_activity_reg_seq.sql:null:7bf1bfe49a9c4ef5bec43b60eb7a47e05dcfa0d9:create

create sequence halo.gom_activity_reg_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache noorder
nocycle nokeep noscale global;

