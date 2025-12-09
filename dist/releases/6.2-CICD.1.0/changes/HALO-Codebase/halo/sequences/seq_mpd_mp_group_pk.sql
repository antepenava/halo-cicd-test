-- liquibase formatted sql
-- changeset HALO:1764328945643 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mpd_mp_group_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mpd_mp_group_pk.sql:null:595f6d79582ede9527944ea2e1f6c1ad49f92b59:create

create sequence halo.seq_mpd_mp_group_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache noorder
nocycle nokeep noscale global;

