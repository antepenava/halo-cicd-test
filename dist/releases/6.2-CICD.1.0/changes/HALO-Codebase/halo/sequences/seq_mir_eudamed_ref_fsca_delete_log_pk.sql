-- liquibase formatted sql
-- changeset HALO:1764328941298 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mir_eudamed_ref_fsca_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mir_eudamed_ref_fsca_delete_log_pk.sql:null:e698afa3c3ac968611d821257ccf8381ed7b2aec:create

create sequence halo.seq_mir_eudamed_ref_fsca_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

