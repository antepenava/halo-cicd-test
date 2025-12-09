-- liquibase formatted sql
-- changeset HALO:1764328944722 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mpd_device_devid_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mpd_device_devid_delete_log_pk.sql:null:41f33e767c048c784428493034818f1d9dcba8d8:create

create sequence halo.seq_mpd_device_devid_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

