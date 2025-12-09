-- liquibase formatted sql
-- changeset HALO:1764328916310 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_goals_performance_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_goals_performance_seq.sql:null:7c176cdec59ebb490a61350382a7ecc431b3c850:create

create sequence halo.gom_goals_performance_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

