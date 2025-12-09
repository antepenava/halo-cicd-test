-- liquibase formatted sql
-- changeset HALO:1764328931319 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_process_master_x_study_reg_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_process_master_x_study_reg_pk.sql:null:bf4fe7eb8c58c49666591e088fa48afb491f98aa:create

create sequence halo.seq_gom_process_master_x_study_reg_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

