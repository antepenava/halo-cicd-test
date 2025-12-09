-- liquibase formatted sql
-- changeset HALO:1764328953746 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_c_ingredient_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_c_ingredient_pk.sql:null:da3c1b55a14181dcd338933dd9b448452c09a490:create

create sequence halo.seq_whodd_c_ingredient_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ cache
10000 order nocycle nokeep noscale global;

