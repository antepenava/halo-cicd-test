-- liquibase formatted sql
-- changeset HALO:1764328955070 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_c_pharma_prod_cd_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_c_pharma_prod_cd_pk.sql:null:622f4044b00f7fa275e5033828884e7e31dd4c98:create

create sequence halo.seq_whodd_c_pharma_prod_cd_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
cache 10000 order nocycle nokeep noscale global;

