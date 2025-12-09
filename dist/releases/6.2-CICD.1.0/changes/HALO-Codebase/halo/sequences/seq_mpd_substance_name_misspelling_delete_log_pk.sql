-- liquibase formatted sql
-- changeset HALO:1764328949640 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mpd_substance_name_misspelling_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mpd_substance_name_misspelling_delete_log_pk.sql:null:e7ceff65c1a2a10ffd870e41f410165ccdefe7e2:create

create sequence halo.seq_mpd_substance_name_misspelling_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

