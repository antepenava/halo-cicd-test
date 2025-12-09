-- liquibase formatted sql
-- changeset HALO:1764328947133 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mpd_mp_prev_dev_prd_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mpd_mp_prev_dev_prd_pk.sql:null:0700c1d3ef020eadd1af1fe5521d59becbc34739:create

create sequence halo.seq_mpd_mp_prev_dev_prd_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

