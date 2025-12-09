-- liquibase formatted sql
-- changeset HALO:1764328951962 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_b_ingredients_cd_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_b_ingredients_cd_pk.sql:null:3cb5c8a3160d460add82e3077007f7103885ca9d:create

create sequence halo.seq_whodd_b_ingredients_cd_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
cache 10000 order nocycle nokeep noscale global;

