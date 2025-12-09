-- liquibase formatted sql
-- changeset HALO:1764328924676 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_dev_si_period_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_dev_si_period_delete_log_pk.sql:null:103108da3549d40e37936dfd18674c64650a8311:create

create sequence halo.seq_gom_dev_si_period_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

