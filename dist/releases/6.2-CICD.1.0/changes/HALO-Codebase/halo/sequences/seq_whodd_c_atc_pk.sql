-- liquibase formatted sql
-- changeset HALO:1764328953277 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_c_atc_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_c_atc_pk.sql:null:9ea41e5d2c68c922e7be8e9795b061853fefa093:create

create sequence halo.seq_whodd_c_atc_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ cache 10000
order nocycle nokeep noscale global;

