-- liquibase formatted sql
-- changeset HALO:1764328919396 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_user_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_user_seq.sql:null:828012ae719a2acb218b3bfbc897d69f2fc2876e:create

create sequence halo.gom_user_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache noorder nocycle
nokeep noscale global;

