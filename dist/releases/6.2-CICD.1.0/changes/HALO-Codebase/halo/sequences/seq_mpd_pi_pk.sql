-- liquibase formatted sql
-- changeset HALO:1764328947795 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mpd_pi_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mpd_pi_pk.sql:null:d63c47e062c9135e1dcfa842835bc5b6a5a60ee7:create

create sequence halo.seq_mpd_pi_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache noorder
nocycle nokeep noscale global;

