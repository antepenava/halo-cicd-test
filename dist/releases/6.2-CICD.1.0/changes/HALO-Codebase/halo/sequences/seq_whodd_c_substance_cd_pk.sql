-- liquibase formatted sql
-- changeset HALO:1764328956087 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_c_substance_cd_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_c_substance_cd_pk.sql:null:c7c5946fbf00e16c44f99d08355d91ceafda6657:create

create sequence halo.seq_whodd_c_substance_cd_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ cache
10000 order nocycle nokeep noscale global;

