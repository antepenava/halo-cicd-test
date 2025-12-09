-- liquibase formatted sql
-- changeset HALO:1764328933898 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_idf_drug_en_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_idf_drug_en_delete_log_pk.sql:null:0edba36433c86359711de6186263cd6ba2985aeb:create

create sequence halo.seq_idf_drug_en_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
cache 20 noorder nocycle nokeep noscale global;

