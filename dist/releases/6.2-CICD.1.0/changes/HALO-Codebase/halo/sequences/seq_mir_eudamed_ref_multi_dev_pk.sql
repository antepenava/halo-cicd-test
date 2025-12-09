-- liquibase formatted sql
-- changeset HALO:1764328941485 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mir_eudamed_ref_multi_dev_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mir_eudamed_ref_multi_dev_pk.sql:null:93776231bd440364dcce3d5e5bc54992aa48329f:create

create sequence halo.seq_mir_eudamed_ref_multi_dev_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache noorder nocycle nokeep noscale global;

