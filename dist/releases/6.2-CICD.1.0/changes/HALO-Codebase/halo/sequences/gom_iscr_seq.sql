-- liquibase formatted sql
-- changeset HALO:1764328916477 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_iscr_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_iscr_seq.sql:null:a357b84ff0c6561f534e2470d68927d3ba7967bb:create

create sequence halo.gom_iscr_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache noorder nocycle
nokeep noscale global;

