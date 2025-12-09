-- liquibase formatted sql
-- changeset HALO:1764328922266 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gmdn_term_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gmdn_term_delete_log_pk.sql:null:8453e12cb32472ce6e072e57b28c64d36f10615f:create

create sequence halo.seq_gmdn_term_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
order nocycle nokeep noscale global;

