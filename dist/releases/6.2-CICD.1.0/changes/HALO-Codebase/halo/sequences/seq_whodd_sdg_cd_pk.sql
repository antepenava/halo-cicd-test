-- liquibase formatted sql
-- changeset HALO:1764328958395 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_sdg_cd_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_sdg_cd_pk.sql:null:9d1f58c2920dbf74ae3700946b8a3707fbe82948:create

create sequence halo.seq_whodd_sdg_cd_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache order
nocycle nokeep noscale global;

