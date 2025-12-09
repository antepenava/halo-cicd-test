-- liquibase formatted sql
-- changeset HALO:1764328949051 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mpd_st_pharm_form_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mpd_st_pharm_form_pk.sql:null:286f834afc32dc523cd1070f3e28e87aa13b84da:create

create sequence halo.seq_mpd_st_pharm_form_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

