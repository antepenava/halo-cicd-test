-- liquibase formatted sql
-- changeset HALO:1764328946437 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mpd_mp_pharm_form_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mpd_mp_pharm_form_pk.sql:null:0c1c7bce3f9bfda7ae214cbe90cd43f6432cbdae:create

create sequence halo.seq_mpd_mp_pharm_form_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

