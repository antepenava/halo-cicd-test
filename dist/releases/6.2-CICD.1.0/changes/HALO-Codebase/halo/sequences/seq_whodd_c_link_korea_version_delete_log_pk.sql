-- liquibase formatted sql
-- changeset HALO:1764328954189 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_c_link_korea_version_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_c_link_korea_version_delete_log_pk.sql:null:cbc2d5f7d4501b79942646faddb8605a38c90d15:create

create sequence halo.seq_whodd_c_link_korea_version_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
cache 10000 order nocycle nokeep noscale global;

