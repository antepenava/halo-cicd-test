-- liquibase formatted sql
-- changeset HALO:1764328949751 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mpd_substance_name_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mpd_substance_name_pk.sql:null:4b72a3d56e92672dadcceeeb1062018b68ec8d4b:create

create sequence halo.seq_mpd_substance_name_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

