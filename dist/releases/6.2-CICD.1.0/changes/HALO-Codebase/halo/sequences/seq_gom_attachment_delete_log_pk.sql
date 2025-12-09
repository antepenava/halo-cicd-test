-- liquibase formatted sql
-- changeset HALO:1764328922971 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_attachment_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_attachment_delete_log_pk.sql:null:bc355dce065ffea099a55aac40a22c40e94525dd:create

create sequence halo.seq_gom_attachment_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

