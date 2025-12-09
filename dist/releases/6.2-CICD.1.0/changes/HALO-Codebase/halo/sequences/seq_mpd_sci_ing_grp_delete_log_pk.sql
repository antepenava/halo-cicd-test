-- liquibase formatted sql
-- changeset HALO:1764328947854 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mpd_sci_ing_grp_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mpd_sci_ing_grp_delete_log_pk.sql:null:ab87e3cacb7f077f57c9e3e5dc8f98c475d94158:create

create sequence halo.seq_mpd_sci_ing_grp_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

