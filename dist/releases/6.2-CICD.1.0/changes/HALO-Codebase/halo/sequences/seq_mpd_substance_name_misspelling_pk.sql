-- liquibase formatted sql
-- changeset HALO:1764328949697 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mpd_substance_name_misspelling_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mpd_substance_name_misspelling_pk.sql:null:b79c76e74db6bfda3bf2c5698c6ff019cea1d454:create

create sequence halo.seq_mpd_substance_name_misspelling_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache noorder nocycle nokeep noscale global;

