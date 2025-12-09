-- liquibase formatted sql
-- changeset HALO:1764328934019 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_idf_drug_jp_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_idf_drug_jp_delete_log_pk.sql:null:2037ace11f70ae5c3efc48ac156b336fbf704129:create

create sequence halo.seq_idf_drug_jp_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
cache 20 noorder nocycle nokeep noscale global;

