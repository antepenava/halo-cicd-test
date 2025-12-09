-- liquibase formatted sql
-- changeset HALO:1764328948022 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mpd_sci_ing_grp_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mpd_sci_ing_grp_pk.sql:null:1865cb05b1ba2e296c37ebb18beb49eabc04302d:create

create sequence halo.seq_mpd_sci_ing_grp_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

