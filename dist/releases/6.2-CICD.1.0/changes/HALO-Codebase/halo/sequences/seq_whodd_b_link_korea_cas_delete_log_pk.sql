-- liquibase formatted sql
-- changeset HALO:1764328952179 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_b_link_korea_cas_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_b_link_korea_cas_delete_log_pk.sql:null:7652248d552685d1864f5de9427dd1c3518a65cf:create

create sequence halo.seq_whodd_b_link_korea_cas_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
cache 10000 noorder nocycle nokeep noscale global;

