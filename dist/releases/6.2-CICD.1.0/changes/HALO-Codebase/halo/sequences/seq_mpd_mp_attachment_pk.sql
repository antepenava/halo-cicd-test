-- liquibase formatted sql
-- changeset HALO:1764328945368 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mpd_mp_attachment_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mpd_mp_attachment_pk.sql:null:0bd3f0e10696f8a6145b79b7ca4a2c9e02855eab:create

create sequence halo.seq_mpd_mp_attachment_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

