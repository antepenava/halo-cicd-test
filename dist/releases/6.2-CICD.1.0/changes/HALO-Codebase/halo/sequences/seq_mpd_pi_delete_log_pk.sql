-- liquibase formatted sql
-- changeset HALO:1764328947203 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mpd_pi_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mpd_pi_delete_log_pk.sql:null:78c281c4999e574d573fc21a4358dd2726da3427:create

create sequence halo.seq_mpd_pi_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
order nocycle nokeep noscale global;

