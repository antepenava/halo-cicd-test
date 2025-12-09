-- liquibase formatted sql
-- changeset HALO:1764328942757 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mir_nca_ref_multi_dev_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mir_nca_ref_multi_dev_delete_log_pk.sql:null:7bb5cf4ddc1aab19058a533f38a0658d3aff1605:create

create sequence halo.seq_mir_nca_ref_multi_dev_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

