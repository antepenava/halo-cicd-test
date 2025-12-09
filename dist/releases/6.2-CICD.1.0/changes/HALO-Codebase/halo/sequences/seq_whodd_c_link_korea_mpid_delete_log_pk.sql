-- liquibase formatted sql
-- changeset HALO:1764328954061 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_c_link_korea_mpid_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_c_link_korea_mpid_delete_log_pk.sql:null:143a8ff0984d73f1087f2d52e9aa1e3ce406ec98:create

create sequence halo.seq_whodd_c_link_korea_mpid_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
cache 10000 noorder nocycle nokeep noscale global;

