-- liquibase formatted sql
-- changeset HALO:1764328949520 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mpd_substance_group_substance_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mpd_substance_group_substance_pk.sql:null:c4066a1774681efdc006938935530955cf14b8db:create

create sequence halo.seq_mpd_substance_group_substance_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache noorder nocycle nokeep noscale global;

