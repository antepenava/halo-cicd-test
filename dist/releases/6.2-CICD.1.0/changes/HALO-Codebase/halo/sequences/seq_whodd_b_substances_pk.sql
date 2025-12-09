-- liquibase formatted sql
-- changeset HALO:1764328952941 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_b_substances_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_b_substances_pk.sql:null:b2203cd3027f3a82bda6df340cfa482aacdcd828:create

create sequence halo.seq_whodd_b_substances_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ cache
10000 order nocycle nokeep noscale global;

