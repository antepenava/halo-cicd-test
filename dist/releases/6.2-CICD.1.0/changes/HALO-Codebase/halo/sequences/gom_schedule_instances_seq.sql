-- liquibase formatted sql
-- changeset HALO:1764328918657 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_schedule_instances_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_schedule_instances_seq.sql:null:5594c42f9f9c9a3de2f4f7a4af92cd8c2ecf8184:create

create sequence halo.gom_schedule_instances_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

