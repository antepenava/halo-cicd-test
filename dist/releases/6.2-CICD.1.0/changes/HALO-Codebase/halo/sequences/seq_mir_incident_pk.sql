-- liquibase formatted sql
-- changeset HALO:1764328941920 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mir_incident_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mir_incident_pk.sql:null:a25593798fb5980dffd5a90cd2a0924125f02885:create

create sequence halo.seq_mir_incident_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache noorder
nocycle nokeep noscale global;

