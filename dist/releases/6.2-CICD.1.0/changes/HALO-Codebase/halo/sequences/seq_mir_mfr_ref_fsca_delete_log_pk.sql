-- liquibase formatted sql
-- changeset HALO:1764328942370 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mir_mfr_ref_fsca_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mir_mfr_ref_fsca_delete_log_pk.sql:null:b580212e01aefa911fb1440632ad387449f664f4:create

create sequence halo.seq_mir_mfr_ref_fsca_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

