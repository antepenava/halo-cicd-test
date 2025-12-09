-- liquibase formatted sql
-- changeset HALO:1764328930313 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_orgentity_x_study_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_orgentity_x_study_delete_log_pk.sql:null:f3045d5a56ba8d2a2bef55044a7d7b541b3cfd0a:create

create sequence halo.seq_gom_orgentity_x_study_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

