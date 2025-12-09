-- liquibase formatted sql
-- changeset HALO:1764328922907 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_attachment_annotations_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_attachment_annotations_pk.sql:null:d4991bbe97413c7242d4577c0856b216ccfab6de:create

create sequence halo.seq_gom_attachment_annotations_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

