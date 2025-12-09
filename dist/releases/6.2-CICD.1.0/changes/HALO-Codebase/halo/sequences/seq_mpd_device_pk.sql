-- liquibase formatted sql
-- changeset HALO:1764328944844 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mpd_device_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mpd_device_pk.sql:null:28e7e90679dd66f5dfe2c6235e7e408425ffb21e:create

create sequence halo.seq_mpd_device_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache noorder
nocycle nokeep noscale global;

