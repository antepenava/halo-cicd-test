-- liquibase formatted sql
-- changeset HALO:1764328912792 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_attachment_metadata_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_attachment_metadata_seq.sql:null:8d5dfb293cce5ec02ded3315b9f9da446c0760e1:create

create sequence halo.gom_attachment_metadata_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

