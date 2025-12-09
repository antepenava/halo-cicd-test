-- liquibase formatted sql
-- changeset HALO:1764328955503 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_c_prod_type_cd_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_c_prod_type_cd_pk.sql:null:84f0e06eef4d16b92b78def698ef984d868cc4f3:create

create sequence halo.seq_whodd_c_prod_type_cd_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ cache
10000 order nocycle nokeep noscale global;

