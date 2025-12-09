-- liquibase formatted sql
-- changeset HALO:1764328949858 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mpd_substance_ssi_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mpd_substance_ssi_pk.sql:null:ca3fccd08661c7aa73e4585503c639cc73038e20:create

create sequence halo.seq_mpd_substance_ssi_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

