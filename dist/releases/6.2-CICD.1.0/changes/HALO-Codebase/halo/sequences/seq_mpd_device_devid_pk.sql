-- liquibase formatted sql
-- changeset HALO:1764328944788 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mpd_device_devid_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mpd_device_devid_pk.sql:null:03381f0d4adfb46f176cee29a42ee410e8aba23f:create

create sequence halo.seq_mpd_device_devid_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

