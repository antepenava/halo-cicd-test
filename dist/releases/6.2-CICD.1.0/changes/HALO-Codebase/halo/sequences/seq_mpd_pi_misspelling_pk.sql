-- liquibase formatted sql
-- changeset HALO:1764328947738 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mpd_pi_misspelling_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mpd_pi_misspelling_pk.sql:null:3fdb57be738c8d1dee2fec0dea9123d11f09544f:create

create sequence halo.seq_mpd_pi_misspelling_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

