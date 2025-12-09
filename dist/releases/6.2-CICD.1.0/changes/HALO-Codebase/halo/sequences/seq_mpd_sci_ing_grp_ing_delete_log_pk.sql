-- liquibase formatted sql
-- changeset HALO:1764328947913 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mpd_sci_ing_grp_ing_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mpd_sci_ing_grp_ing_delete_log_pk.sql:null:c8abf82475cc856817cfafbf81a1fd480306b0c2:create

create sequence halo.seq_mpd_sci_ing_grp_ing_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

