-- liquibase formatted sql
-- changeset HALO:1764328944907 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mpd_event_queue.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mpd_event_queue.sql:null:5ae1efabbbfca1e76e5c0bbbc7ed6d149cc4e505:create

create sequence halo.seq_mpd_event_queue minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache noorder
nocycle nokeep noscale global;

