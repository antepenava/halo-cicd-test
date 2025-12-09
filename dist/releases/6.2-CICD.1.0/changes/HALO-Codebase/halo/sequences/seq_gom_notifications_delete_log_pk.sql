-- liquibase formatted sql
-- changeset HALO:1764328929969 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_notifications_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_notifications_delete_log_pk.sql:null:3bd95624ae4a3ed18a44cb68c7431d429dccc124:create

create sequence halo.seq_gom_notifications_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

