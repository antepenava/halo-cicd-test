-- liquibase formatted sql
-- changeset HALO:1764328955214 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_c_pharma_prod_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_c_pharma_prod_pk.sql:null:1adb443d6ef98797a72ba34a08cd4edc55f931e5:create

create sequence halo.seq_whodd_c_pharma_prod_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ cache
10000 order nocycle nokeep noscale global;

