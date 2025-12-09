-- liquibase formatted sql
-- changeset HALO:1764328931779 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_rmd_x_risk_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_rmd_x_risk_delete_log_pk.sql:null:9ee658ae4699e58faae68a759971b28ec585cafc:create

create sequence halo.seq_gom_rmd_x_risk_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

