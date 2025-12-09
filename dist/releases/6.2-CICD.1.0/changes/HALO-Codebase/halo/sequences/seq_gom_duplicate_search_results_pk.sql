-- liquibase formatted sql
-- changeset HALO:1764328925214 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_duplicate_search_results_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_duplicate_search_results_pk.sql:null:35a41e6a4bbbe50b6ab2d5d727e545daf9b6ffae:create

create sequence halo.seq_gom_duplicate_search_results_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

