-- liquibase formatted sql
-- changeset HALO:1764328953810 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_c_link_korea_cas_cd_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_c_link_korea_cas_cd_pk.sql:null:bc017b165d53880e7c1fb17b9347d8ab90d1986a:create

create sequence halo.seq_whodd_c_link_korea_cas_cd_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
cache 10000 order nocycle nokeep noscale global;

