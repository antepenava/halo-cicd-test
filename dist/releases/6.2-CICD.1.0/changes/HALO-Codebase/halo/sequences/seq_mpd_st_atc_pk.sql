-- liquibase formatted sql
-- changeset HALO:1764328948816 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mpd_st_atc_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mpd_st_atc_pk.sql:null:5f8927f67144a4657a4ba2fe786ff90aafc1ce58:create

create sequence halo.seq_mpd_st_atc_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache noorder
nocycle nokeep noscale global;

