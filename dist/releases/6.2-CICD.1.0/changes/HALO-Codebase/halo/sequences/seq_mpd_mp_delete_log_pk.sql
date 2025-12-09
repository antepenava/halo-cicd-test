-- liquibase formatted sql
-- changeset HALO:1764328945450 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mpd_mp_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mpd_mp_delete_log_pk.sql:null:3cae054529d259a2ab751609c75aa8e96e25218c:create

create sequence halo.seq_mpd_mp_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
order nocycle nokeep noscale global;

