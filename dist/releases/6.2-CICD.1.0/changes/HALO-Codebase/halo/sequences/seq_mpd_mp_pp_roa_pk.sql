-- liquibase formatted sql
-- changeset HALO:1764328947002 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mpd_mp_pp_roa_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mpd_mp_pp_roa_pk.sql:null:7169193bdb304b44c55217e0e691c4ac129c1bb9:create

create sequence halo.seq_mpd_mp_pp_roa_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache noorder
nocycle nokeep noscale global;

