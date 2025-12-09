-- liquibase formatted sql
-- changeset HALO:1764328919204 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_therapy_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_therapy_seq.sql:null:5fd236617a21aa4aa6baa198a4c8fc58679d7435:create

create sequence halo.gom_therapy_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache noorder
nocycle nokeep noscale global;

