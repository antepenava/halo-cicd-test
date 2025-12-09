-- liquibase formatted sql
-- changeset HALO:1764328940842 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mir_device_info_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mir_device_info_delete_log_pk.sql:null:682599d8cced5bc28576fb50ebd4652d2bbbec97:create

create sequence halo.seq_mir_device_info_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

