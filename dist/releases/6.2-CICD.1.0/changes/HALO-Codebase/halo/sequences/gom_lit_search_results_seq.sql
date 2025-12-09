-- liquibase formatted sql
-- changeset HALO:1764328916587 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_lit_search_results_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_lit_search_results_seq.sql:null:15e6bcb2f80b9b862ec86a634fd5fa12b3a38c74:create

create sequence halo.gom_lit_search_results_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

