-- liquibase formatted sql
-- changeset HALO:1764328941863 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mir_incident_info_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mir_incident_info_pk.sql:null:4fd62b809535d8b98f7df512c1b60bf102cf4ce6:create

create sequence halo.seq_mir_incident_info_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

