-- liquibase formatted sql
-- changeset HALO:1764328948530 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mpd_sp_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mpd_sp_pk.sql:null:f1961cbff9bf199d275a44e4bfaadbb9a21b69d1:create

create sequence halo.seq_mpd_sp_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache noorder
nocycle nokeep noscale global;

