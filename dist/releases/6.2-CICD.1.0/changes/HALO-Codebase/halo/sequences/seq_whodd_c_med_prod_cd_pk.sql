-- liquibase formatted sql
-- changeset HALO:1764328954321 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_c_med_prod_cd_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_c_med_prod_cd_pk.sql:null:b5ea08cd852aeccb3fd2423efbef1e8167c21d32:create

create sequence halo.seq_whodd_c_med_prod_cd_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ cache
10000 order nocycle nokeep noscale global;

