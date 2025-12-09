-- liquibase formatted sql
-- changeset HALO:1764328944177 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mir_similar_incidents_period_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mir_similar_incidents_period_delete_log_pk.sql:null:c6111408b4fb88ed9bf2c34497bf2f7d44af212f:create

create sequence halo.seq_mir_similar_incidents_period_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

