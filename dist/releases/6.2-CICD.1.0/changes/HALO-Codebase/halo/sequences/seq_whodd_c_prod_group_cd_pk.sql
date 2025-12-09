-- liquibase formatted sql
-- changeset HALO:1764328955300 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_c_prod_group_cd_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_c_prod_group_cd_pk.sql:null:dbeea5bcc0973bbfac1461fad5d0976766ad6bf3:create

create sequence halo.seq_whodd_c_prod_group_cd_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ cache
10000 order nocycle nokeep noscale global;

