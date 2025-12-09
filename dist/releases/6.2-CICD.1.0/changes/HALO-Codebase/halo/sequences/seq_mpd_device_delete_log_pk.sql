-- liquibase formatted sql
-- changeset HALO:1764328944667 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mpd_device_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mpd_device_delete_log_pk.sql:null:5056076684ba80cb37224cafa9be47c94a55d62b:create

create sequence halo.seq_mpd_device_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
order nocycle nokeep noscale global;

