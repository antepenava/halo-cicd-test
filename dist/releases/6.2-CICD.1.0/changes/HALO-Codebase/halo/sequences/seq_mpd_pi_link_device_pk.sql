-- liquibase formatted sql
-- changeset HALO:1764328947475 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mpd_pi_link_device_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mpd_pi_link_device_pk.sql:null:41f9c949c7cff2df6c1451c0ec4e7bb08b4a03fd:create

create sequence halo.seq_mpd_pi_link_device_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

