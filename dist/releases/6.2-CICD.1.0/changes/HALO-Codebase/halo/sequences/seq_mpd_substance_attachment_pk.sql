-- liquibase formatted sql
-- changeset HALO:1764328949223 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mpd_substance_attachment_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mpd_substance_attachment_pk.sql:null:9f615a615c2822be20d99f6666f396186a478833:create

create sequence halo.seq_mpd_substance_attachment_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache noorder nocycle nokeep noscale global;

