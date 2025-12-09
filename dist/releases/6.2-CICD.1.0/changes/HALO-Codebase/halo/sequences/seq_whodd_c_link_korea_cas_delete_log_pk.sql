-- liquibase formatted sql
-- changeset HALO:1764328953868 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_c_link_korea_cas_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_c_link_korea_cas_delete_log_pk.sql:null:a0a13a52a45219485ea4abf3900bb35f00db5732:create

create sequence halo.seq_whodd_c_link_korea_cas_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
cache 10000 noorder nocycle nokeep noscale global;

