-- liquibase formatted sql
-- changeset HALO:1764328939665 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mir_clinical_event_info_code_choice_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mir_clinical_event_info_code_choice_delete_log_pk.sql:null:1bb51c654e35ff03e3d81971cf45459dcf047906:create

create sequence halo.seq_mir_clinical_event_info_code_choice_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment
by 1 /* start with n */ nocache order nocycle nokeep noscale global;

