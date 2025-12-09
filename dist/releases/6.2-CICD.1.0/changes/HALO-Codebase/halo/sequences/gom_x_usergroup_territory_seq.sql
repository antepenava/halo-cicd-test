-- liquibase formatted sql
-- changeset HALO:1764328920130 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_x_usergroup_territory_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_x_usergroup_territory_seq.sql:null:170ae642e264450b3a21eb14e47c4e4eb809088e:create

create sequence halo.gom_x_usergroup_territory_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache noorder nocycle nokeep noscale global;

