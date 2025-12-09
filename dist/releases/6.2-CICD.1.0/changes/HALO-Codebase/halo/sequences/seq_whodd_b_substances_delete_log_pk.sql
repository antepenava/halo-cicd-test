-- liquibase formatted sql
-- changeset HALO:1764328952876 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_b_substances_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_b_substances_delete_log_pk.sql:null:b16083ca164c3b294fe833da3d33237741b176e4:create

create sequence halo.seq_whodd_b_substances_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
cache 10000 noorder nocycle nokeep noscale global;

