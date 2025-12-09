-- liquibase formatted sql
-- changeset HALO:1764328940058 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mir_dev_distrib_country_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mir_dev_distrib_country_delete_log_pk.sql:null:c4913931f63cef77ac519d8eb757e7a30686e9c6:create

create sequence halo.seq_mir_dev_distrib_country_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

