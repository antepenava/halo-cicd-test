-- liquibase formatted sql
-- changeset HALO:1764328952075 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_b_ingredients_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_b_ingredients_pk.sql:null:ec9650d23edc9a76891785a0216555395af7b835:create

create sequence halo.seq_whodd_b_ingredients_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ cache
10000 order nocycle nokeep noscale global;

