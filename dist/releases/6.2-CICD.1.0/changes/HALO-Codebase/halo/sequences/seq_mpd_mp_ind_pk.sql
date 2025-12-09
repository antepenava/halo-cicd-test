-- liquibase formatted sql
-- changeset HALO:1764328945764 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mpd_mp_ind_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mpd_mp_ind_pk.sql:null:7830aa659dd81fe6f9e29511d2e0304ae7da5a93:create

create sequence halo.seq_mpd_mp_ind_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache noorder
nocycle nokeep noscale global;

