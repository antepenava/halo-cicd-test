-- liquibase formatted sql
-- changeset HALO:1764328939535 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mir_admin_info_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mir_admin_info_delete_log_pk.sql:null:bee1d8e462f16bddf783931fe85c9252c4b4f7d5:create

create sequence halo.seq_mir_admin_info_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

