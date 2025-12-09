-- liquibase formatted sql
-- changeset HALO:1764328941743 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mir_incident_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mir_incident_delete_log_pk.sql:null:3abb41f14d9d13a0fc2646293a31a592923a47ed:create

create sequence halo.seq_mir_incident_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

