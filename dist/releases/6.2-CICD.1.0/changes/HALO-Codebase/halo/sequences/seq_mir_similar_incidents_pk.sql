-- liquibase formatted sql
-- changeset HALO:1764328944299 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mir_similar_incidents_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mir_similar_incidents_pk.sql:null:7b541be0437bf2614e68d6a2b1a38d93bd0bcf34:create

create sequence halo.seq_mir_similar_incidents_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

