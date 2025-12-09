-- liquibase formatted sql
-- changeset HALO:1764328940591 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mir_device_class_ivdr_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mir_device_class_ivdr_delete_log_pk.sql:null:591b77790e02e6abc8a173ebceffc3757731eca7:create

create sequence halo.seq_mir_device_class_ivdr_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

