-- liquibase formatted sql
-- changeset HALO:1764328958462 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_sdg_content_cd_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_sdg_content_cd_pk.sql:null:0435a5ac55cad19b7c236c23c5f3d2983f508c6f:create

create sequence halo.seq_whodd_sdg_content_cd_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
order nocycle nokeep noscale global;

