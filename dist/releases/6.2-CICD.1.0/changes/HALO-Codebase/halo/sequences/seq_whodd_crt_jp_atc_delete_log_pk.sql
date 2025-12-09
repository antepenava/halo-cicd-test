-- liquibase formatted sql
-- changeset HALO:1764328957388 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_crt_jp_atc_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_crt_jp_atc_delete_log_pk.sql:null:e39ee35cacedeaa2d0b256e3059079ca8e8705ca:create

create sequence halo.seq_whodd_crt_jp_atc_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
cache 10000 noorder nocycle nokeep noscale global;

