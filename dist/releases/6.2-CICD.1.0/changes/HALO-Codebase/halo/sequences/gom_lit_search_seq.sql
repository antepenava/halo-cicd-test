-- liquibase formatted sql
-- changeset HALO:1764328916648 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_lit_search_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_lit_search_seq.sql:null:b77e1a26048cc6fa8cf30218992390269b56a31e:create

create sequence halo.gom_lit_search_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache noorder
nocycle nokeep noscale global;

