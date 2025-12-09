-- liquibase formatted sql
-- changeset HALO:1764328942501 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mir_mfr_ref_multi_dev_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mir_mfr_ref_multi_dev_delete_log_pk.sql:null:26bd2312cbda3da50b0bab19dc3b916f9ac21048:create

create sequence halo.seq_mir_mfr_ref_multi_dev_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

