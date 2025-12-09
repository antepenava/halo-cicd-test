-- liquibase formatted sql
-- changeset HALO:1764328949285 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mpd_substance_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mpd_substance_delete_log_pk.sql:null:5750d0196175d8f4da6b8178c45012c94a51a6e2:create

create sequence halo.seq_mpd_substance_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

