-- liquibase formatted sql
-- changeset HALO:1764328946499 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mpd_mp_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mpd_mp_pk.sql:null:3adc5f4f51f00840d71186e820705e495aae274a:create

create sequence halo.seq_mpd_mp_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache noorder
nocycle nokeep noscale global;

