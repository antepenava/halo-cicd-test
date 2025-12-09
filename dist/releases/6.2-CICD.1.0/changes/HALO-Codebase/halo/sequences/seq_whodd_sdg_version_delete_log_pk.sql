-- liquibase formatted sql
-- changeset HALO:1764328959012 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_sdg_version_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_sdg_version_delete_log_pk.sql:null:2c5d91f6ff5363b3d2e8cb7d91be7673b0d73774:create

create sequence halo.seq_whodd_sdg_version_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

