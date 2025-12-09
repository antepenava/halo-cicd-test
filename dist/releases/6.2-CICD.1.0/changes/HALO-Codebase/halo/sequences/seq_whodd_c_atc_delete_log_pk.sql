-- liquibase formatted sql
-- changeset HALO:1764328953214 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_c_atc_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_c_atc_delete_log_pk.sql:null:5402617252700d623c59fb7f4007d3b1381cde1c:create

create sequence halo.seq_whodd_c_atc_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
cache 10000 noorder nocycle nokeep noscale global;

