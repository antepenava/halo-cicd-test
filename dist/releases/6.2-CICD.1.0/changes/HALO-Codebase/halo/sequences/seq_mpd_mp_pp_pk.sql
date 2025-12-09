-- liquibase formatted sql
-- changeset HALO:1764328946877 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mpd_mp_pp_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mpd_mp_pp_pk.sql:null:db0879db89504264710ed14ab19ae1d0d3b8829e:create

create sequence halo.seq_mpd_mp_pp_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache noorder
nocycle nokeep noscale global;

