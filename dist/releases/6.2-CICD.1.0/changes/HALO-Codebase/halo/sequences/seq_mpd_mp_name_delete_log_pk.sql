-- liquibase formatted sql
-- changeset HALO:1764328946168 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mpd_mp_name_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mpd_mp_name_delete_log_pk.sql:null:d62e9ad3cd79451b53cb3c1c4e90454836d41482:create

create sequence halo.seq_mpd_mp_name_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

