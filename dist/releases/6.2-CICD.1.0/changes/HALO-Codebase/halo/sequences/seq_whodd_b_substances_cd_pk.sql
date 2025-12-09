-- liquibase formatted sql
-- changeset HALO:1764328952814 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_b_substances_cd_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_b_substances_cd_pk.sql:null:35f76a41b010521928640669d2e5d0b255ec2fa0:create

create sequence halo.seq_whodd_b_substances_cd_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ cache
10000 order nocycle nokeep noscale global;

