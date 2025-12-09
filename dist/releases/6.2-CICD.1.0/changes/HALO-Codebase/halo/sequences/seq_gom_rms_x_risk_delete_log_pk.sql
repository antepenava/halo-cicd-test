-- liquibase formatted sql
-- changeset HALO:1764328932039 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_rms_x_risk_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_rms_x_risk_delete_log_pk.sql:null:62e53f82647242d876c6d51c53c5cfb37b4ae042:create

create sequence halo.seq_gom_rms_x_risk_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

