-- liquibase formatted sql
-- changeset HALO:1764328918729 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_schedule_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_schedule_seq.sql:null:bc9cb63aec1d3f8239e3916f5edf9a861f3d7487:create

create sequence halo.gom_schedule_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache noorder
nocycle nokeep noscale global;

