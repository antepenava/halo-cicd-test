-- liquibase formatted sql
-- changeset HALO:1764328939797 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mir_clinical_event_info_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mir_clinical_event_info_delete_log_pk.sql:null:ce4ad4a1e19a9fa651da90b904e084264675ba71:create

create sequence halo.seq_mir_clinical_event_info_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

