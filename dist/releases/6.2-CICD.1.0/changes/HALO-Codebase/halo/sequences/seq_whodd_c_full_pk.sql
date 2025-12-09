-- liquibase formatted sql
-- changeset HALO:1764328953550 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_c_full_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_c_full_pk.sql:null:35d2da6b245b388a4ff278047bad4b74b0a08dab:create

create sequence halo.seq_whodd_c_full_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ cache 10000
order nocycle nokeep noscale global;

