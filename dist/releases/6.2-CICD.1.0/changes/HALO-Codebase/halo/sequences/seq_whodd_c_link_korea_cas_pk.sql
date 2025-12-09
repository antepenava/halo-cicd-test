-- liquibase formatted sql
-- changeset HALO:1764328953934 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_c_link_korea_cas_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_c_link_korea_cas_pk.sql:null:c2800fb15103075d73024f26e99123f6d2450d68:create

create sequence halo.seq_whodd_c_link_korea_cas_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
cache 10000 order nocycle nokeep noscale global;

