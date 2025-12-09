-- liquibase formatted sql
-- changeset HALO:1764328944542 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mpd_device_batch_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mpd_device_batch_delete_log_pk.sql:null:2dbb097312ac87458ce22b34187714a3752e57b3:create

create sequence halo.seq_mpd_device_batch_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

