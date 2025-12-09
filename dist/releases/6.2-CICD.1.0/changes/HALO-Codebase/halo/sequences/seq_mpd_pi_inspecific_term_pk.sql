-- liquibase formatted sql
-- changeset HALO:1764328947329 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mpd_pi_inspecific_term_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mpd_pi_inspecific_term_pk.sql:null:5198d30fe976932419699fc728a152b539928b7d:create

create sequence halo.seq_mpd_pi_inspecific_term_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache noorder nocycle nokeep noscale global;

