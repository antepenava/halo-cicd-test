-- liquibase formatted sql
-- changeset HALO:1764328931722 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_risk_x_rmm_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_risk_x_rmm_delete_log_pk.sql:null:3562c4b747f0fdf21c77b5042bf3a7dc4a80a172:create

create sequence halo.seq_gom_risk_x_rmm_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

