-- liquibase formatted sql
-- changeset HALO:1764328949970 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mpd_substance_subid_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mpd_substance_subid_pk.sql:null:349b654b49fa56f9ec1429610f65e0c65ed7362e:create

create sequence halo.seq_mpd_substance_subid_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

