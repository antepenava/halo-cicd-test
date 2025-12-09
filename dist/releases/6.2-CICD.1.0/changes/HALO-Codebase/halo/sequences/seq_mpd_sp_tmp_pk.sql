-- liquibase formatted sql
-- changeset HALO:1764328948586 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mpd_sp_tmp_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mpd_sp_tmp_pk.sql:null:66c08486ae5cb034acb3b0e7ac8392ed092c8f15:create

create sequence halo.seq_mpd_sp_tmp_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache noorder
nocycle nokeep noscale global;

