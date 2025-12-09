-- liquibase formatted sql
-- changeset HALO:1764328957560 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_crt_jp_generic_names_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_crt_jp_generic_names_delete_log_pk.sql:null:db2c72c701c9291eb7340c9384695302e75907f7:create

create sequence halo.seq_whodd_crt_jp_generic_names_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
cache 10000 noorder nocycle nokeep noscale global;

