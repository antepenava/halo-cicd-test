-- liquibase formatted sql
-- changeset HALO:1764328913202 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_burn_links_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_burn_links_seq.sql:null:d0ae8d2914041e170f859ad7a7746b468e16ccdb:create

create sequence halo.gom_burn_links_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache noorder
nocycle nokeep noscale global;

