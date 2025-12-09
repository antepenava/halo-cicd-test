-- liquibase formatted sql
-- changeset HALO:1764328921185 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_adr_reaction_field_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_adr_reaction_field_pk.sql:null:123889322505d08b97221f205b9ccd13091a839d:create

create sequence halo.seq_adr_reaction_field_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

