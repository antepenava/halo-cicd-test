-- liquibase formatted sql
-- changeset HALO:1764328932711 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_user_widgets_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_user_widgets_delete_log_pk.sql:null:d5dbde62bcc39dc904fa0382174eed8509a538e7:create

create sequence halo.seq_gom_user_widgets_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

