-- liquibase formatted sql
-- changeset HALO:1764328916205 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_format_excel_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_format_excel_seq.sql:null:2b5fe7d3e77c7f0aa0fdd3e86c429e0aa99158fd:create

create sequence halo.gom_format_excel_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache noorder
nocycle nokeep noscale global;

