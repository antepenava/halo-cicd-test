-- liquibase formatted sql
-- changeset HALO:1764328914106 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_documents_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_documents_seq.sql:null:67013357b145533b230e0f7705f512f3bb0f6802:create

create sequence halo.gom_documents_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache noorder
nocycle nokeep noscale global;

