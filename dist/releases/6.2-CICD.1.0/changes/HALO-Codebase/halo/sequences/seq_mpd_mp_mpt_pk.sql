-- liquibase formatted sql
-- changeset HALO:1764328946105 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mpd_mp_mpt_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mpd_mp_mpt_pk.sql:null:ba57b70ace28f3344c511b231ad9725986fdc826:create

create sequence halo.seq_mpd_mp_mpt_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache noorder
nocycle nokeep noscale global;

