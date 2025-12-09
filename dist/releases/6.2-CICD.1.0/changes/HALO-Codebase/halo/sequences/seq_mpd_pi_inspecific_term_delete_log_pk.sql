-- liquibase formatted sql
-- changeset HALO:1764328947269 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mpd_pi_inspecific_term_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mpd_pi_inspecific_term_delete_log_pk.sql:null:629466b220da3c8c3ec8badf5362d1cc3e7cfa88:create

create sequence halo.seq_mpd_pi_inspecific_term_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

