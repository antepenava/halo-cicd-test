-- liquibase formatted sql
-- changeset HALO:1764328949804 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mpd_substance_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mpd_substance_pk.sql:null:3383dc27cfe49f90ac4aa978f5d046274025570f:create

create sequence halo.seq_mpd_substance_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache noorder
nocycle nokeep noscale global;

