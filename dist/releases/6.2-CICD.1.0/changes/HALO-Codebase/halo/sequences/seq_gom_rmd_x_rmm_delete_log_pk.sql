-- liquibase formatted sql
-- changeset HALO:1764328931843 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_rmd_x_rmm_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_rmd_x_rmm_delete_log_pk.sql:null:c289fed05a84d2d2d3d07851cc7564c3fe8fdd39:create

create sequence halo.seq_gom_rmd_x_rmm_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

