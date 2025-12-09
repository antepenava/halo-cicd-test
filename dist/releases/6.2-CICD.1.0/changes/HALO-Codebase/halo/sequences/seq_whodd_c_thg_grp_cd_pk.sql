-- liquibase formatted sql
-- changeset HALO:1764328956280 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_c_thg_grp_cd_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_c_thg_grp_cd_pk.sql:null:ee0cbe0d8991ebb43b4b1faf642d5637c0dc46ec:create

create sequence halo.seq_whodd_c_thg_grp_cd_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ cache
10000 order nocycle nokeep noscale global;

