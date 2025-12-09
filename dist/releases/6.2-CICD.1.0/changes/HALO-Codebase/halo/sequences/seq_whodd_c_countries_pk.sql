-- liquibase formatted sql
-- changeset HALO:1764328953487 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_c_countries_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_c_countries_pk.sql:null:2ea6c6396ba8f6af1f68f0a56c170942470bd083:create

create sequence halo.seq_whodd_c_countries_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ cache
10000 order nocycle nokeep noscale global;

