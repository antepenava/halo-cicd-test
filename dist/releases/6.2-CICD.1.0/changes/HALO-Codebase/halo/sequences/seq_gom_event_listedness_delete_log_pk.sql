-- liquibase formatted sql
-- changeset HALO:1764328928252 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_event_listedness_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_event_listedness_delete_log_pk.sql:null:0a62f3cef4eff2e001eb96bbef6078db0cf80678:create

create sequence halo.seq_gom_event_listedness_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

