-- liquibase formatted sql
-- changeset HALO:1764328951678 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_b_drug_dict_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_b_drug_dict_delete_log_pk.sql:null:10dffefc95e1ba614464268713a5fa079fb93e86:create

create sequence halo.seq_whodd_b_drug_dict_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
cache 10000 noorder nocycle nokeep noscale global;

