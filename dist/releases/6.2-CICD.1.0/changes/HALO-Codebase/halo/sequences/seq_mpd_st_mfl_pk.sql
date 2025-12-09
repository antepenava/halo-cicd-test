-- liquibase formatted sql
-- changeset HALO:1764328948932 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mpd_st_mfl_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mpd_st_mfl_pk.sql:null:71a5d48528ba5d1ac345bf86df03f2a9b74faa75:create

create sequence halo.seq_mpd_st_mfl_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache noorder
nocycle nokeep noscale global;

