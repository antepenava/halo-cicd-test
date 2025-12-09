-- liquibase formatted sql
-- changeset HALO:1764328941803 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mir_incident_field_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mir_incident_field_pk.sql:null:a8017a1a9fa50f75fc0f56c64b14f7a25606c7bb:create

create sequence halo.seq_mir_incident_field_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

