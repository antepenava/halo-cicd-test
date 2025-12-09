-- liquibase formatted sql
-- changeset HALO:1764328912321 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\defective_incident_pk_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/defective_incident_pk_seq.sql:null:69534a6a4a29fd2becebb1e3ee5b43cb40ffbab6:create

create sequence halo.defective_incident_pk_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

