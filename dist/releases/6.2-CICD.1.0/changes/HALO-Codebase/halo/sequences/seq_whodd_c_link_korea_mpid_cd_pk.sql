-- liquibase formatted sql
-- changeset HALO:1764328953999 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_c_link_korea_mpid_cd_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_c_link_korea_mpid_cd_pk.sql:null:edaf07ff25974de1579d190713d2eba7630e581c:create

create sequence halo.seq_whodd_c_link_korea_mpid_cd_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
cache 10000 order nocycle nokeep noscale global;

