-- liquibase formatted sql
-- changeset HALO:1764328955826 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_c_reference_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_c_reference_pk.sql:null:4ccdcd42754cfe26ad5aa8a38639f550724c10c4:create

create sequence halo.seq_whodd_c_reference_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ cache
10000 order nocycle nokeep noscale global;

