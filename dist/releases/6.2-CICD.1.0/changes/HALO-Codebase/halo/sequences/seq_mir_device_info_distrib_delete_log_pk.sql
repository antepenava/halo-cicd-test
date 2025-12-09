-- liquibase formatted sql
-- changeset HALO:1764328940897 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mir_device_info_distrib_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mir_device_info_distrib_delete_log_pk.sql:null:0c0615fb439279da950808d43d1d473144537503:create

create sequence halo.seq_mir_device_info_distrib_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

