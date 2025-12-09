-- liquibase formatted sql
-- changeset HALO:1764328916142 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_event_listedness_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_event_listedness_seq.sql:null:75e0235c9906980136b8963dee9bd4cde7533675:create

create sequence halo.gom_event_listedness_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

