-- liquibase formatted sql
-- changeset HALO:1764328955435 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_c_prod_group_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_c_prod_group_pk.sql:null:287ff6e3b6ec6cbae2e172ffb97c90eb07f75f0f:create

create sequence halo.seq_whodd_c_prod_group_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ cache
10000 order nocycle nokeep noscale global;

