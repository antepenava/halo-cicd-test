-- liquibase formatted sql
-- changeset HALO:1764328949400 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mpd_substance_group_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mpd_substance_group_pk.sql:null:049a883b874f284ef71482b373404bc27eddce83:create

create sequence halo.seq_mpd_substance_group_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

