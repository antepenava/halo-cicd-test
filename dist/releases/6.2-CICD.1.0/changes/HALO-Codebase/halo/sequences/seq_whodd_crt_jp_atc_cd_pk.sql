-- liquibase formatted sql
-- changeset HALO:1764328957320 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_crt_jp_atc_cd_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_crt_jp_atc_cd_pk.sql:null:e158991a6833410bdc5e4c724ddf927523835f2b:create

create sequence halo.seq_whodd_crt_jp_atc_cd_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ cache
10000 order nocycle nokeep noscale global;

