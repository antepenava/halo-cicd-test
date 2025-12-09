-- liquibase formatted sql
-- changeset HALO:1764328953615 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_c_ingredient_cd_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_c_ingredient_cd_pk.sql:null:56ccd2b895cd74b918f1e8fddc263af770bab6ae:create

create sequence halo.seq_whodd_c_ingredient_cd_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ cache
10000 order nocycle nokeep noscale global;

