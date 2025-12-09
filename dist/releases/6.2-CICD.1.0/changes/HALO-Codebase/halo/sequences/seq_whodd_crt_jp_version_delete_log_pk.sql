-- liquibase formatted sql
-- changeset HALO:1764328958066 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_crt_jp_version_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_crt_jp_version_delete_log_pk.sql:null:1fe4674c309d655b1f7c527fa48a669981e1efa0:create

create sequence halo.seq_whodd_crt_jp_version_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
cache 10000 order nocycle nokeep noscale global;

