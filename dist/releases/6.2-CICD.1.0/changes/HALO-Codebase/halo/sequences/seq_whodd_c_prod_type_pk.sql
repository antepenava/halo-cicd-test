-- liquibase formatted sql
-- changeset HALO:1764328955630 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_c_prod_type_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_c_prod_type_pk.sql:null:9f76d510fbfc2d11ee4e19e5b08e089e87906bcf:create

create sequence halo.seq_whodd_c_prod_type_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ cache
10000 order nocycle nokeep noscale global;

