-- liquibase formatted sql
-- changeset HALO:1764328944481 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mpd_attachment_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mpd_attachment_pk.sql:null:ee155f4c5025bea2eed6796025421b9624ac6e71:create

create sequence halo.seq_mpd_attachment_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

