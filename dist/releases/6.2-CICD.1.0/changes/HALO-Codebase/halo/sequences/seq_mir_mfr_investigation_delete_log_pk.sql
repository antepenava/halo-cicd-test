-- liquibase formatted sql
-- changeset HALO:1764328942244 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mir_mfr_investigation_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mir_mfr_investigation_delete_log_pk.sql:null:1c1ea421de8bdc9ff4a71cdbef44d7989fd737f2:create

create sequence halo.seq_mir_mfr_investigation_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

