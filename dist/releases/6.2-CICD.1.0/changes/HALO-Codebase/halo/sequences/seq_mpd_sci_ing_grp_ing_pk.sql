-- liquibase formatted sql
-- changeset HALO:1764328947967 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mpd_sci_ing_grp_ing_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mpd_sci_ing_grp_ing_pk.sql:null:b10780f5ae5a0c96f3e3077c5a8727a4e11e1e14:create

create sequence halo.seq_mpd_sci_ing_grp_ing_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

