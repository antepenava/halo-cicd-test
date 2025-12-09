-- liquibase formatted sql
-- changeset HALO:1764328944604 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mpd_device_batch_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mpd_device_batch_pk.sql:null:fd82ba21934c8a1ef82c0a9d102478f0219fd48e:create

create sequence halo.seq_mpd_device_batch_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

