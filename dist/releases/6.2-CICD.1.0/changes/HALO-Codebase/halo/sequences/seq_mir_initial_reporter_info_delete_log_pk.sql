-- liquibase formatted sql
-- changeset HALO:1764328941989 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mir_initial_reporter_info_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mir_initial_reporter_info_delete_log_pk.sql:null:c1ae4f7df31eaee7152d20645725b2ccf7567dca:create

create sequence halo.seq_mir_initial_reporter_info_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

