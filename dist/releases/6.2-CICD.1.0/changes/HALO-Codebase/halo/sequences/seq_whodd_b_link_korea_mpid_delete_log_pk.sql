-- liquibase formatted sql
-- changeset HALO:1764328952336 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_b_link_korea_mpid_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_b_link_korea_mpid_delete_log_pk.sql:null:f4f14513e5aa6ee053d67502ccdf201101836617:create

create sequence halo.seq_whodd_b_link_korea_mpid_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
cache 10000 noorder nocycle nokeep noscale global;

