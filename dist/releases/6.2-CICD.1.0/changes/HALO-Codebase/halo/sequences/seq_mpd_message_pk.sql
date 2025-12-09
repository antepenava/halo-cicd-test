-- liquibase formatted sql
-- changeset HALO:1764328945043 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mpd_message_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mpd_message_pk.sql:null:65d5c633f1bcf9845110ab4cbcbc81b164986ca9:create

create sequence halo.seq_mpd_message_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache noorder
nocycle nokeep noscale global;

