-- liquibase formatted sql
-- changeset HALO:1764328913267 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_capa_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_capa_seq.sql:null:d26d61a623477160f8d6cfbe7c64b08eecd6a465:create

create sequence halo.gom_capa_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache noorder nocycle
nokeep noscale global;

