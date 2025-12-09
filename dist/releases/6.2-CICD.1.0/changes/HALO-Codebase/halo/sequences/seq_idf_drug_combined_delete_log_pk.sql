-- liquibase formatted sql
-- changeset HALO:1764328933776 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_idf_drug_combined_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_idf_drug_combined_delete_log_pk.sql:null:7f9545112eb8c514589889da5543ad4669524844:create

create sequence halo.seq_idf_drug_combined_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
cache 20 noorder nocycle nokeep noscale global;

