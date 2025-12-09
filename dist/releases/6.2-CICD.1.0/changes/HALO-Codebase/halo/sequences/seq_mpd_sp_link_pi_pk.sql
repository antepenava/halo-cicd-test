-- liquibase formatted sql
-- changeset HALO:1764328948473 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mpd_sp_link_pi_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mpd_sp_link_pi_pk.sql:null:0bf98b06648a6e32e1167ea4fc8aac3b07b49d6c:create

create sequence halo.seq_mpd_sp_link_pi_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

