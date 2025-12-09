-- liquibase formatted sql
-- changeset HALO:1764328912509 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_actions_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_actions_seq.sql:null:74114cb8007c5742bf35696507b5d6464f102660:create

create sequence halo.gom_actions_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache noorder
nocycle nokeep noscale global;

