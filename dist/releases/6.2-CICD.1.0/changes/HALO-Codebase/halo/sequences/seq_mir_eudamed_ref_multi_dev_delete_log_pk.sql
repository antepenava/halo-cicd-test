-- liquibase formatted sql
-- changeset HALO:1764328941420 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mir_eudamed_ref_multi_dev_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mir_eudamed_ref_multi_dev_delete_log_pk.sql:null:e17077132101e52facc71b0f9ff183012437622f:create

create sequence halo.seq_mir_eudamed_ref_multi_dev_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

