-- liquibase formatted sql
-- changeset HALO:1764328952128 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_b_link_korea_cas_cd_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_b_link_korea_cas_cd_pk.sql:null:896ebcd8016ec6a43fc528af0235c269ae95b826:create

create sequence halo.seq_whodd_b_link_korea_cas_cd_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
cache 10000 order nocycle nokeep noscale global;

