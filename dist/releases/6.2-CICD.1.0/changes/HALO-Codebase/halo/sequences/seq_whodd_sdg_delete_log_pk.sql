-- liquibase formatted sql
-- changeset HALO:1764328958665 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_sdg_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_sdg_delete_log_pk.sql:null:e1b61f47ad64504b9a73dce38edf292c3e209160:create

create sequence halo.seq_whodd_sdg_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

