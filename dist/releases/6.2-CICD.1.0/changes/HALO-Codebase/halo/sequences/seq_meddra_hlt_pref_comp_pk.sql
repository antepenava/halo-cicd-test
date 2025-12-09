-- liquibase formatted sql
-- changeset HALO:1764328935583 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_meddra_hlt_pref_comp_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_meddra_hlt_pref_comp_pk.sql:null:6457d50556031741d3c68c1543ec88e58af61b20:create

create sequence halo.seq_meddra_hlt_pref_comp_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
order nocycle nokeep noscale global;

