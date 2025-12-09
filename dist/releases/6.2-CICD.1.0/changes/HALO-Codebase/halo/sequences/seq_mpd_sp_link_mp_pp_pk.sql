-- liquibase formatted sql
-- changeset HALO:1764328948353 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mpd_sp_link_mp_pp_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mpd_sp_link_mp_pp_pk.sql:null:a3d29ff036e659746a7b15d073cbeba1d740d16c:create

create sequence halo.seq_mpd_sp_link_mp_pp_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

